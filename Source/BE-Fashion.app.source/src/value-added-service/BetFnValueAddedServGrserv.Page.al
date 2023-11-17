/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594073 "BET FN Value Added Serv.GrServ"
{
    // version FN,VAS

    // beterna FD 02.11.2021  - #16223 Value Added Services

    Caption = 'Value Added Serv. Gr. Services';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Value Added Serv.GrLine";
    SourceTableView = sorting(Sequence);
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ValueAddedServiceCode; Rec."Value Added Service Code")
                {
                    ToolTip = 'Specifies the Value Added Service Code.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(VASDescription; Rec."VAS Description")
                {
                    ToolTip = 'Specifies the VAS Description.';
                }
                field(VASAppliesTo; Rec."VAS Applies-To")
                {
                    ToolTip = 'Specifies the VAS Applies-To.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
                }
            }
        }
    }

    actions
    {
    }
}

