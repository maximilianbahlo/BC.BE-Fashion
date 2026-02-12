/// <summary>
/// [purch-order-split]
/// Modules: 
/// </summary>
page 5407538 "BET FN Purchase Order Split Lt"
{
    // HB HW 26.06.14 Übernahme aus ML

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Purchase Order Splits';
    CardPageId = "BET FN Purchase Order Spt Crd";
    DataCaptionFields = "No.", Description;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Purchase Order Spt Hdr";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    Editable = false;
                }
                field("Destination Document No."; Rec."Destination Document No.")
                {
                    Editable = false;
                }
                field(Finished; Rec.Finished)
                {
                }
            }
        }
    }

    actions
    {
    }
}

