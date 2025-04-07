/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
page 5407839 "BET FN Collective Inv Lt Lt"
{

    ApplicationArea = All;
    Caption = 'Collective Invoice Lists';
    CardPageId = "BET FN Collective Inv Lt Crd";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Collective Inv Lt Hdr";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Association No."; Rec."Association No.")
                {
                }
                field("Date Filter"; Rec."Date Filter")
                {
                    ToolTip = 'Specifies the Date Filter.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field(Canceled; Rec.Canceled)
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
    }
}

