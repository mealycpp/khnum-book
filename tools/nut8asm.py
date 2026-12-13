"""nut8asm.py -- the NUT-8 assembler: one .asm file in, one Verilog ROM module out.
   python3 nut8asm.py prog.asm module_name out.v
   Syntax: one instruction per line; 'label:' before it; ';' starts a comment;
   'name = value' defines a constant; numbers are decimal, 0x.. hex, 0b.. binary or 'c' (a character).
   Every word is 16 bits: the opcode in the upper byte, the operand in the lower byte. WORD n puts a raw word.
   Unused addresses hold HALT, so a program that runs off its end stops."""
import sys, re

OPS = {'NOP': 0x00, 'LDI': 0x01, 'LD': 0x02, 'ST': 0x03, 'ADD': 0x04, 'ADDI': 0x05, 'SUB': 0x06, 'SUBI': 0x07,
       'AND': 0x08, 'ANDI': 0x09, 'OR': 0x0A, 'ORI': 0x0B, 'XOR': 0x0C, 'XORI': 0x0D, 'SHL': 0x0E, 'SHR': 0x0F,
       'JMP': 0x10, 'JZ': 0x11, 'JNZ': 0x12, 'JC': 0x13, 'JNC': 0x14, 'IN': 0x15, 'OUT': 0x16, 'CALL': 0x17,
       'RET': 0x18, 'LDP': 0x19, 'STP': 0x1A, 'CMP': 0x1B, 'CMPI': 0x1C, 'HALT': 0x1F}
NO_OPERAND = {'NOP', 'SHL', 'SHR', 'RET', 'HALT'}


def num(tok, syms):
    tok = tok.strip()
    if re.fullmatch(r"'.'", tok): return ord(tok[1])
    if tok in syms: return syms[tok]
    return int(tok, 0)


def assemble(src):
    lines, syms, pc = [], {}, 0
    for n, raw in enumerate(src.splitlines(), 1):
        line = raw.split(';')[0].strip()
        m = re.fullmatch(r'(\w+)\s*=\s*(\S+)', line)
        if m: syms[m.group(1)] = num(m.group(2), syms); continue
        while True:
            m = re.match(r'(\w+):\s*(.*)', line)
            if not m: break
            if m.group(1) in syms: raise SystemExit(f'line {n}: label {m.group(1)} defined twice')
            syms[m.group(1)] = pc; line = m.group(2).strip()
        if line:
            lines.append((pc, n, line, raw.split(';', 1)[1].strip() if ';' in raw else '')); pc += 1
    if pc > 256: raise SystemExit('program longer than 256 words')
    words = []
    for pc, n, line, cmt in lines:
        parts = line.split(None, 1)
        op = parts[0].upper()
        if op == 'WORD':                          # a raw 16-bit word, e.g. an opcode the CPU does not know
            words.append((pc, num(parts[1], syms) & 0xFFFF, line, cmt)); continue
        if op not in OPS: raise SystemExit(f'line {n}: unknown instruction {op}')
        if op in NO_OPERAND:
            if len(parts) > 1: raise SystemExit(f'line {n}: {op} takes no operand')
            k = 0
        else:
            if len(parts) < 2: raise SystemExit(f'line {n}: {op} needs an operand')
            k = num(parts[1], syms)
            if not 0 <= k <= 255: raise SystemExit(f'line {n}: operand {k} out of range')
        words.append((pc, (OPS[op] << 8) | k, line, cmt))
    return words


def verilog(words, name, srcname):
    out = [f'// {name}.v -- made by nut8asm.py from {srcname}: change the .asm, not this file',
           f'//   a synchronous ROM of 256 16-bit words; unused addresses hold HALT (1F00)',
           f'module {name} (',
           '    input  wire        clk,',
           '    input  wire [7:0]  a,',
           "    output reg  [15:0] q = 16'h0000",
           ');',
           '    function [15:0] word(input [7:0] i);',
           '        case (i)']
    for pc, w, line, cmt in words:
        out.append(f"            8'h{pc:02X}: word = 16'h{w:04X};   // {line}" + (f'   ; {cmt}' if cmt else ''))
    out += ["            default: word = 16'h1F00;", '        endcase', '    endfunction',
            '    always @(posedge clk) q <= word(a);', 'endmodule', '']
    return '\n'.join(out)


if __name__ == '__main__':
    src, name, dst = sys.argv[1:4]
    w = assemble(open(src).read())
    open(dst, 'w').write(verilog(w, name, src.split('/')[-1]))
    print(f'{len(w)} words -> {dst}')
