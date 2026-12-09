# 2010 Street Fighter (Japan) — disassembly

ca65-syntax source that rebuilds the ROM **byte for byte**. For personal study. No ROM image is
included, but the `prg*.asm` files and `chr.bin` hold every byte of the game, so treat them like
the ROM itself.

Source ROM: 262,160 bytes, MD5 `1d59f7f167612eb492ea9f963db53523`.

## Build

    make          # ca65 + ld65 (cc65 toolchain)
    make pybuild  # no cc65 needed: bundled Python assembler, same output

## Files

| File | Contents |
|---|---|
| `main.asm` | header, includes every bank, then `chr.bin` |
| `constants.inc` | PPU/APU/MMC3 register names, named RAM |
| `prg00.asm` … `prg15.asm` | one file per 8 KB PRG bank |
| `chr.bin` | CHR-ROM (graphics), included as binary |
| `nes.cfg`, `Makefile` | linker config and build rules |
| `2010_Street_Fighter_JP.mlb` | Mesen labels: put it next to the ROM with the same base name, or import it in the debugger |

## Hardware layout

MMC3 (mapper 4), 16 × 8 KB PRG, 128 KB CHR-ROM, PRG mode 0:
`$8000` = R6 (`prg_bank_8000`, `$A0`), `$A000` = R7 (`prg_bank_A000`, `$A1`), `$C000`/`$E000` = the
last two banks, always mapped. `apply_prg_banks` writes `$A0`/`$A1` to the mapper.

Linked banks (always mapped together; some instructions straddle the seam): 8→9, 10→11, 12→13, 14→15.

| Bank | Runs at | | Code bytes | Notes |
|---|---|---|---|---|
| 0 | $8000 | switchable | - |  |
| 1 | $8000 | switchable | 357 |  |
| 2 | $8000 | switchable | - |  |
| 3 | $A000 | switchable | - |  |
| 4 | $8000 | switchable | - |  |
| 5 | $8000 | switchable | 476 |  |
| 6 | $8000 | switchable | - |  |
| 7 | $A000 | switchable | - |  |
| 8 | $8000 | switchable | 2203 |  |
| 9 | $A000 | switchable | 769 |  |
| 10 | $8000 | switchable | 1755 |  |
| 11 | $A000 | switchable | 2771 |  |
| 12 | $8000 | switchable | 6402 |  |
| 13 | $A000 | switchable | 4902 |  |
| 14 | $C000 | fixed | 6852 |  |
| 15 | $E000 | fixed | 6184 |  |

## Verification

* **Rebuild**: assembling the source gives the original ROM byte for byte.
* **Coverage**: the game was played headless in Mesen 2.2.1, once from each of the 32 steps of
  the stage order (forced through `stage_step`), plus the attract demo, an unassisted run to game
  over, and natural play. **30,281 of 32,645 code bytes (92.8 %) ran.**
* **Instruction alignment**: every instruction address Mesen executed during a gameplay
  session (5,328 distinct addresses) is an instruction start in this source.

## Named routines

| Name | Bank | Address |
|---|---|---|
| `stage_order_table` | 12 | `$81D1` |
| `apply_prg_banks` | 14 | `$C000` |
| `restore_mmc3_regs` | 14 | `$C032` |
| `wait_frame` | 14 | `$C048` |
| `select_game_banks` | 14 | `$C07F` |
| `read_joypads` | 14 | `$C183` |
| `queue_sound` | 14 | `$C1A1` |
| `nmi` | 14 | `$C275` |
| `irq` | 14 | `$C3BD` |
| `upload_palette` | 14 | `$C5E8` |
| `nmi_ppu_jobs` | 14 | `$C64F` |
| `reset` | 15 | `$FF80` |

## Jump tables

`b08_jump_engine` (bank 8, `$8023`): call with A = index; the `.word` table right after the
`JSR` is emitted as labels.

## Named RAM

| Address | Name |
|---|---|
| `$10` | `pad1_held` |
| `$11` | `pad2_held` |
| `$12` | `pad1_pressed` |
| `$13` | `pad2_pressed` |
| `$14` | `pad1_prev` |
| `$15` | `pad2_prev` |
| `$4B` | `sound_queue_len` |
| `$86` | `mmc3_select_shadow` |
| `$A0` | `prg_bank_8000` |
| `$A1` | `prg_bank_A000` |
| `$A4` | `nmi_done` |
| `$A5` | `frame_counter` |
| `$A8` | `planet` |
| `$A9` | `stage_in_planet` |
| `$AA` | `area` |
| `$AB` | `stage_step` |
| `$AC` | `ppuctrl_shadow` |
| `$AD` | `ppumask_shadow` |
| `$AE` | `irq_vector` |
| `$B5` | `lives` |
| `$03D8` | `sound_queue` |

## Stage system

`stage_step` (`$AB`) indexes `stage_order_table`. Each entry's low 7 bits give the area (`$AA`);
`planet = area >> 2` (`$A8`, also the map-data bank) and `stage_in_planet = area & 3` (`$A9`).
Areas `$14`/`$15` are the transitions between stages; bit 7 marks the first stage of a planet.

## Known limits

* Most labels are address-based (`sub_XXXX`, `b12_loc_XXXX`; the `bNN_` prefix is the bank).
* Data is emitted as raw `.byte`, except pointer tables, which are symbolic (`.word label`, or
  `.byte <label` / `.byte >label` for split tables).
* 10 calls into the other switchable window couldn't be tied to one bank. They stay
  numeric and are marked `; target in a switchable bank`.
* Code reached only through rare paths (1,067 instructions) was found statically and
  never ran. Routines like that are marked `; (not executed during recorded play)`.
* Not relocatable everywhere: numeric pointers into switchable banks remain. Edits that keep
  the same size are safe.
