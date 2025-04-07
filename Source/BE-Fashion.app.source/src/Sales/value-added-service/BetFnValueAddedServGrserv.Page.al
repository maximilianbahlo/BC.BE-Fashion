/// <summary>
/// [value-added-services]
/// Modules: 
/// </summary>
page 5594073 "BET FN Value Added Serv.GrServ"
{
    // version FN,VAS
    Caption = 'Value Added Serv. Gr. Services';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Value Added Serv.GrLine";
    SourceTableView = sorting(Sequence);
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ValueAddedServiceCode; Rec."Value Added Service Code")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(VASDescription; Rec."VAS Description")
                {
                }
                field(VASAppliesTo; Rec."VAS Applies-To")
                {
                }
                field(Sequence; Rec.Sequence)
                {
                }
            }
        }
    }

    actions
    {
    }
}

