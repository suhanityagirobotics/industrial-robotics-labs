! ABB GoFa (CRB 15000) - final RAPID program of Lab 1 (MainModule).
! Values copied from the lab report. The configuration data and external axes
! of each robtarget are shortened to "...", so this file is for reading,
! not for loading onto a controller.
! AOpenGripper and ACloseGripper are procedures defined in the globalProcedures
! module (not included here).
! Note: main() uses wi_homePosition, but the target declared in this module is
! wi_homePosition10 (same as on the pendant screenshot).

MODULE MainModule
    CONST robtarget wi_homePosition10 := [[879.77,-32.35,558.46],[0.0200215,0.968078,0.238879,0.0732202],...];
    CONST robtarget P1 := [[879.83,-32.30,558.29],[0.0199951,0.968078,0.238911,0.0731238],...];
    CONST robtarget P2 := [[767.23,402.28,558.05],[0.0200159,0.968085,0.238918,0.0730018],...];
    CONST robtarget p1shape := [[530.01,-4.82,727.53],[0.166555,0.772896,0.208366,0.575738],...];
    CONST robtarget P2shape := [[625.22,179.27,493.11],[0.0571496,0.834853,0.370928,0.402699],...];
    CONST robtarget p3shape := [[578.89,-305.94,480.29],[0.198912,0.916921,0.0324804,0.344435],...];
    CONST robtarget Homenew := [[671.17,-46.84,606.04],[0.0147216,0.963869,0.264468,-0.0282341],...];
    CONST robtarget pickup := [[667.23,10.07,266.97],[0.0145784,0.951884,0.305324,-0.0219582],...];
    CONST robtarget Placeapp := [[629.82,402.69,660.22],[0.000357024,0.956934,0.290032,-0.0126158],...];
    CONST robtarget Place := [[702.40,467.82,265.91],[0.000227808,-0.9539,-0.298641,0.029807],...];
    CONST robtarget Sq1 := [[512.89,405.26,827.88],[0.217044,0.684318,0.232441,0.65618],...];
    CONST robtarget Sq2 := [[515.85,323.52,482.49],[0.183758,0.788129,0.317642,0.494154],...];
    CONST robtarget sq3 := [[518.46,13.97,482.24],[0.183822,0.78824,0.317652,0.493947],...];
    CONST robtarget Sq4 := [[472.59,14.18,735.73],[0.262684,0.610418,0.245915,0.705629],...];

    ! Go to the home position, then repeat a motion to P1 five times
    PROC main()
        MoveJ wi_homePosition, v1500, z10, tool0;
        FOR i FROM 1 TO 5 DO
            MoveJ P1, v1000, z50, tool0;
        ENDFOR
    ENDPROC

    ! Open and close the gripper with pauses in between
    PROC grippertest()
        AOpenGripper;
        WaitTime 2;
        ACloseGripper;
        WaitTime 2;
        AOpenGripper;
    ENDPROC

    ! Move through three taught points (a triangle) and return to the first one
    PROC Shape()
        MoveJ p1shape, v1000, z50, tool0;
        MoveJ P2shape, v1000, z50, tool0;
        MoveJ p3shape, v1000, z50, tool0;
        MoveJ p1shape, v1000, z50, tool0;
    ENDPROC

    ! Pick up the cube, carry it around the square Sq1 -> Sq4, and place it
    PROC Myprogram()
        MoveJ Homenew, v1000, z50, tool0;
        WaitTime 2;
        AOpenGripper;
        MoveJ pickup, v1000, z50, tool0;
        WaitTime 1;
        AOpenGripper;
        WaitTime 2;
        ACloseGripper;
        MoveJ Sq1, v1000, z50, tool0;
        MoveJ Sq2, v1000, z50, tool0;
        MoveJ sq3, v1000, z50, tool0;
        MoveJ Sq4, v1000, z50, tool0;
        WaitTime 2;
        MoveJ Place, v1000, z50, tool0;
        WaitTime 2;
        AOpenGripper;
        WaitTime 3;
        ACloseGripper;
    ENDPROC
ENDMODULE
