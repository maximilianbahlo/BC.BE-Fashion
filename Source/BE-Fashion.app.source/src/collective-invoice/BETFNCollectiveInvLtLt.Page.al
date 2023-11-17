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

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Association No."; Rec."Association No.")
                {
                    ToolTip = 'Specifies the Association No.';
                }
                field("Date Filter"; Rec."Date Filter")
                {
                    ToolTip = 'Specifies the Date Filter.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies if document is canceled.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
            }
        }
    }

    actions
    {
    }
}

