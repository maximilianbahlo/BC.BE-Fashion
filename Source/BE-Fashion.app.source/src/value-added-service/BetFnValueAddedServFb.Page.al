/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594074 "BET FN Value Added Serv. FB"
{
    // version FN,VAS

    // beterna FD 02.11.2021  - #16223 Value Added Services

    Caption = 'Value Added Services';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Value Added Serv. Ass.";
    SourceTableTemporary = true;  // #TODO prüfen
    SourceTableView = sorting(Sequence);


    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Value Added Service Code"; Rec."Value Added Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Value Added Service Code.';
                    Visible = false;
                }
                field("VAS Description"; Rec."VAS Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the VAS Description.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        GetVAS();
    end;

    trigger OnAfterGetRecord()
    begin
        GetVAS();
    end;

    var
        ValueAddedServicesMgt_GC: Codeunit "BET FN Value Added Serv. Mgt.";
        SourceSystemId_G: Guid;

    local procedure GetVAS()
    var
        SourceTable_L: Integer;
        SourceSystemId_L: Guid;
    begin
        Rec.FilterGroup(4);
        if not Evaluate(SourceTable_L,Rec.GetFilter("Source Table")) then
            exit;
        SourceSystemId_L := Rec.GetFilter("Source SystemId");
        Rec.FilterGroup(0);
        
        if (SourceSystemId_L <> SourceSystemId_G)
        then begin
            ValueAddedServicesMgt_GC.GetTempVASFromFilter(Rec, SourceTable_L, SourceSystemId_L);
            SourceSystemId_G := SourceSystemId_L;
        end;
    end;

    procedure SetVASFilters(var ValueAddedServicesAssigned_PT: Record "BET FN Value Added Serv. Ass.")
    begin
        Rec.Reset();
        Rec.DeleteAll();

        Rec.CopyFilters(ValueAddedServicesAssigned_PT);
        GetVAS();

        if Rec.FindLast() then;
        CurrPage.Update(false);
    end;
}

