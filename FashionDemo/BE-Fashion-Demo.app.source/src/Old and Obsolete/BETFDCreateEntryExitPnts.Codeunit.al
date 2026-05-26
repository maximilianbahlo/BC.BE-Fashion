#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594407 "BET FD Create Entry/Exit Pnts"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateEntryExitPoints();
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo entry/exit points
    /// </summary>
    local procedure CreateEntryExitPoint(var EntryExitPoint: Record "Entry/Exit Point"; EntryExitPointCode: Code[10]; Desc: Text[100])
    begin
        if not EntryExitPoint.Get(EntryExitPointCode) then begin
            EntryExitPoint.Init();
            EntryExitPoint.Validate(Code, EntryExitPointCode);
            EntryExitPoint.Validate(Description, Desc);
            EntryExitPoint.Insert(true);
        end;
    end;

    /// <summary>
    /// Create entry/exit points
    /// </summary>
    local procedure CreateEntryExitPoints()
    var
        EntryExitPoint: Record "Entry/Exit Point";
    begin
        CreateEntryExitPoint(EntryExitPoint, '0001', 'Shanghai');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0002', 'Ningbo');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0003', 'Hong Kong');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0004', 'Chittagong');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0005', 'Chennai');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0006', 'Dubai');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0007', 'Istanbul');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0008', 'Rotterdam');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0009', 'Hamburg');
        Clear(EntryExitPoint);
        CreateEntryExitPoint(EntryExitPoint, '0010', 'Frankfurt am Main');
        Clear(EntryExitPoint);
    end;
}