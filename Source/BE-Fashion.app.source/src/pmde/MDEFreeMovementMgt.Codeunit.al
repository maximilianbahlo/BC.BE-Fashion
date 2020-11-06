/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407669 "MDE Free Movement Mgt."
{

    trigger OnRun()
    begin
    end;


    procedure InitMDEProcessForFreePutAway(var MDEProcess_PT: Record "MDE Process")
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        //Steuerung TEMP extern
        MDEProcess_PT.Type := MDEProcess_PT.Type::"Free Put-away";
    end;


    procedure InitMDEProcessForFreeTake(var MDEProcess_PT: Record "MDE Process")
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        //Steuerung TEMP extern
        MDEProcess_PT.Type := MDEProcess_PT.Type::"Free Take";
    end;


    procedure GetFreeTakeCaption(): Text
    var
        FreeTakeTxt: Label 'Free Take';
    begin
        exit(FreeTakeTxt);
    end;


    procedure GetFreePutAwayCaption(): Text
    var
        FreePutAwayTxt: Label 'Free Put Away';
    begin
        exit(FreePutAwayTxt);
    end;
}

