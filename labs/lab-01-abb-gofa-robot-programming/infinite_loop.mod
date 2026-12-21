! ABB GoFa (CRB 15000) - infinite loop, way 1 (WHILE TRUE DO ... ENDWHILE).
! The robot moves home -> P1 -> P2 again and again until it is stopped.
! Way 2 needs no loop in the code: the routine is written without a loop and the
! run mode on the FlexPendant is set to Continuous instead of Single cycle.
! Values copied from the lab report; configuration data shortened to "...",
! so this file is for reading, not for loading onto a controller.

MODULE MainModule
    CONST robtarget wi_homePosition10 := [[879.77,-32.35,558.46],[0.0200215,0.968078,0.238879,0.0732202],...];
    CONST robtarget P1 := [[879.83,-32.30,558.29],[0.0199951,0.968078,0.238911,0.0731238],...];
    CONST robtarget P2 := [[767.23,402.28,558.05],[0.0200159,0.968085,0.238918,0.0730018],...];

    PROC main()
        MoveJ wi_homePosition, v1500, z10, tool0;
        WHILE TRUE DO
            MoveJ wi_homePosition, v1000, z50, tool0;
            MoveJ P1, v1000, z50, tool0;
            MoveJ P2, v1000, z50, tool0;
        ENDWHILE
    ENDPROC

    PROC grippertest()
        AOpenGripper;
        WaitTime 2;
        ACloseGripper;
        WaitTime 2;
        AOpenGripper;
    ENDPROC
ENDMODULE
