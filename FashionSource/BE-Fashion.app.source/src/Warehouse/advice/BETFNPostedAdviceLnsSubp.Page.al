/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232561 "BET FN Posted Advice Lns Subp"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Posted Advice Line";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1140000)
            {
                Editable = false;
                ShowCaption = false;
                field("Posted Whse. Receipt No."; Rec."Posted Whse. Receipt No.")
                {
                    Editable = false;
                }
                field("Posted Whse. Receipt Line No."; Rec."Posted Whse. Receipt Line No.")
                {
                    Editable = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    Editable = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    Editable = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    Editable = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by "GTIN Code", switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    Editable = false;
                }
                field("Qty. Received Part QM"; Rec."Qty. Received Part QM")
                {
                }
                field("Missing Qty. in Adv.Finished"; Rec."Missing Qty. in Adv.Finished")
                {
                }
                field("Not orderd"; Rec."Not orderd")
                {
                    Editable = false;
                }
                field(Canceled; Rec.Canceled)
                {
                    Editable = false;
                }
                field("Canceled Qty."; Rec."Canceled Qty.")
                {
                    Editable = false;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    Editable = false;
                }
                field("Reason Code"; Rec."Reason Code")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

