/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
codeunit 5407668 "MDE Put Away Mgt."
{

    trigger OnRun()
    begin
    end;

    local procedure "###Init Scans###"()
    begin
    end;


    procedure InitMDEProcessForPutAwayFromReceipt(var MDEProcess_PT: Record "MDE Process")
    begin
        //Steuerung TEMP extern
        MDEProcess_PT.Type := MDEProcess_PT.Type::"Put-away from Receipt";
    end;


    procedure GetPutAwayCaption(): Text
    var
        PutAwayTxt: Label 'Put Away Whse. Receipt';
    begin
        exit(PutAwayTxt);
    end;
}

