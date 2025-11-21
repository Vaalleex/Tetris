LIBRARY IEEE;
USE IEEE.std_logic_1164.ALL;
USE IEEE.numeric_std.ALL;
USE WORK.BasicPackage.ALL;
USE WORK.NumbersPackage.ALL;

PACKAGE ScorePackage IS
    -- Función para canal R
    FUNCTION get_digit_R(digit : IN integer; pos_y : IN integer; pos_x : IN integer) RETURN uint04;
    -- Función para canal G  
    FUNCTION get_digit_G(digit : IN integer; pos_y : IN integer; pos_x : IN integer) RETURN uint04;
    -- Función para canal B
    FUNCTION get_digit_B(digit : IN integer; pos_y : IN integer; pos_x : IN integer) RETURN uint04;
END PACKAGE ScorePackage;

PACKAGE BODY ScorePackage IS
    FUNCTION get_digit_R(digit : IN integer; pos_y : IN integer; pos_x : IN integer) RETURN uint04 IS
    BEGIN
        CASE digit IS
            WHEN 0 => RETURN N_0R(pos_y, pos_x);
            WHEN 1 => RETURN N_1R(pos_y, pos_x);
            WHEN 2 => RETURN N_2R(pos_y, pos_x);
            WHEN 3 => RETURN N_3R(pos_y, pos_x);
            WHEN 4 => RETURN N_4R(pos_y, pos_x);
            WHEN 5 => RETURN N_5R(pos_y, pos_x);
            WHEN 6 => RETURN N_6R(pos_y, pos_x);
            WHEN 7 => RETURN N_7R(pos_y, pos_x);
            WHEN 8 => RETURN N_8R(pos_y, pos_x);
            WHEN 9 => RETURN N_9R(pos_y, pos_x);
            WHEN OTHERS => RETURN (OTHERS => '0');
        END CASE;
    END FUNCTION;

    FUNCTION get_digit_G(digit : IN integer; pos_y : IN integer; pos_x : IN integer) RETURN uint04 IS
    BEGIN
        CASE digit IS
            WHEN 0 => RETURN N_0G(pos_y, pos_x);
            WHEN 1 => RETURN N_1G(pos_y, pos_x);
            WHEN 2 => RETURN N_2G(pos_y, pos_x);
            WHEN 3 => RETURN N_3G(pos_y, pos_x);
            WHEN 4 => RETURN N_4G(pos_y, pos_x);
            WHEN 5 => RETURN N_5G(pos_y, pos_x);
            WHEN 6 => RETURN N_6G(pos_y, pos_x);
            WHEN 7 => RETURN N_7G(pos_y, pos_x);
            WHEN 8 => RETURN N_8G(pos_y, pos_x);
            WHEN 9 => RETURN N_9G(pos_y, pos_x);
            WHEN OTHERS => RETURN (OTHERS => '0');
        END CASE;
    END FUNCTION;

    FUNCTION get_digit_B(digit : IN integer; pos_y : IN integer; pos_x : IN integer) RETURN uint04 IS
    BEGIN
        CASE digit IS
            WHEN 0 => RETURN N_0B(pos_y, pos_x);
            WHEN 1 => RETURN N_1B(pos_y, pos_x);
            WHEN 2 => RETURN N_2B(pos_y, pos_x);
            WHEN 3 => RETURN N_3B(pos_y, pos_x);
            WHEN 4 => RETURN N_4B(pos_y, pos_x);
            WHEN 5 => RETURN N_5B(pos_y, pos_x);
            WHEN 6 => RETURN N_6B(pos_y, pos_x);
            WHEN 7 => RETURN N_7B(pos_y, pos_x);
            WHEN 8 => RETURN N_8B(pos_y, pos_x);
            WHEN 9 => RETURN N_9B(pos_y, pos_x);
            WHEN OTHERS => RETURN (OTHERS => '0');
        END CASE;
    END FUNCTION;
END PACKAGE BODY ScorePackage;