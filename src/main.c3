module c3shell;

import std::io;
import raylib6::rl;

fn int main(String[] args) {
    rl::set_config_flags(WINDOW_RESIZABLE);

    rl::init_window(800, 400, "raylib example - basic window from C3");
    defer rl::close_window();

    char[80][20] scr;

    Slice2d{char} screen = array::slice2d(&scr);

    for (int row; row < screen.ylen; row++) {
        for (int col; col < screen.xlen; col++) {
            scr[row][col] = (char) ('a' + row + col);
        }
    }

    rl::set_target_fps(165);

    while (!rl::window_should_close()) {
        @pool() {
            rl::@drawing() {
                rl::clear_background(rl::WHITE);
                defer rl::draw_fps(0, 0);

                for (int row; row < screen.ylen; row++) {
                    for (int col; col < screen.xlen; col++) {
                        rl::draw_rectangle(col * 10, row * 20, 10, 20, rl::BLACK);
                        //rl::draw_rectangle_lines(col * 10, row * 20, 10, 20, rl::GREEN);

                        ZString ch = string::tformat_zstr("%c", screen[row][col]);
                        rl::draw_text(ch, (col * 10) + 2, (row * 20) + 6, 16, rl::WHITE);
                    }
                }
            };
        };
    }

    return 0;
}
