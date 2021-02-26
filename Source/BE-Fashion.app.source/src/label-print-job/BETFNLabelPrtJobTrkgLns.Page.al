/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
page 5079323 "BET FN Label Prt Job Trkg Lns"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Label Print Job Tracking Lines';
    PageType = Worksheet;
    SourceTable = "BET FN Label Print Job Trkg Ln";

    layout
    {
        area(content)
        {
            group(Item)
            {
                Caption = 'Item';
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the number of the item of the assigned label print job line.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the variant of the item of the assigned label print job line.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the colour of the item of the assigned label print job line.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the size run of the item of the assigned label print job line.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the size of the item of the assigned label print job line.';
                }
            }
            group(Quantity)
            {
                Caption = 'Quantity';
                field(LabelPrintJobQty_G; LabelPrintJobQty_G)
                {
                    ApplicationArea = All;
                    Caption = 'Quantity';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    ToolTip = 'Specifies the quantity of the assigned label print job line.';
                }
                field(LabelPrintJobTrackingQty_G; LabelPrintJobTrackingQty_G)
                {
                    ApplicationArea = All;
                    Caption = 'Tracking Quantity';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    ToolTip = 'Specifies the total quantity of the tracking lines.';
                }
                field(OutstandingQty_G; OutstandingQty_G)
                {
                    ApplicationArea = All;
                    Caption = 'Outstanding Quantity';
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    ToolTip = 'Specifies the quantity that is not assigned in the tracking lines.';
                }
            }
            repeater(Group)
            {
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the serial number associated with the line.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the lot number of the item being handled for the associated document line.';
                }
                field(Control5079209; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of labels that should be printed for this tracking line.';

                    trigger OnValidate()
                    begin
                        CalcQuantities(Rec, Rec.Quantity - xRec.Quantity);
                    end;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the line number of the tracking line.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        CalcQuantities(Rec, 0);
    end;

    var
        LabelPrintJobQty_G: Decimal;
        LabelPrintJobTrackingQty_G: Decimal;
        OutstandingQty_G: Decimal;

    local procedure CalcQuantities(LabelPrintJobTrackingLine_PT: Record "BET FN Label Print Job Trkg Ln"; DiffQty_P: Decimal)
    var
        LabelPrintJobLine_LT: Record "BET FN Label Print Job Line";
        LabelPrintJobTrackingLine_LT: Record "BET FN Label Print Job Trkg Ln";
        CannotAssignMoreThanErr: Label 'You can not assign more than %1 units.', Comment = '%1';
    begin
        if LabelPrintJobLine_LT.Get(LabelPrintJobTrackingLine_PT."Document No.", LabelPrintJobTrackingLine_PT."Document Line No.") then begin
            LabelPrintJobQty_G := LabelPrintJobLine_LT.Quantity;

            LabelPrintJobTrackingLine_LT.Reset();
            LabelPrintJobTrackingLine_LT.SetRange("Document No.", LabelPrintJobTrackingLine_PT."Document No.");
            LabelPrintJobTrackingLine_LT.SetRange("Document Line No.", LabelPrintJobTrackingLine_PT."Document Line No.");
            LabelPrintJobTrackingLine_LT.CalcSums(Quantity);
            LabelPrintJobTrackingQty_G := LabelPrintJobTrackingLine_LT.Quantity + DiffQty_P;

            if LabelPrintJobTrackingQty_G > LabelPrintJobQty_G then
                Error(CannotAssignMoreThanErr, LabelPrintJobQty_G);

            OutstandingQty_G := LabelPrintJobQty_G - LabelPrintJobTrackingQty_G;
        end;
    end;
}

