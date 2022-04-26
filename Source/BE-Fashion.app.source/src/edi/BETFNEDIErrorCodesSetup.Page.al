/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407755 "BET FN EDI Error Codes Setup"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'EDI Error Codes Setup';
    PageType = Card;
    SourceTable = "BET FN EDI Error Codes Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Default Error Code"; Rec."Default Error Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Error Code.';
                }
                field("No Process"; Rec."No Process")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if line should not be processed.';
                }
                field("EAN not Valid"; Rec."EAN not Valid")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN not Valid.';
                }
                field("No Internal Participant"; Rec."No Internal Participant")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Internal Participant.';
                }
                field("No EDI Partner"; Rec."No EDI Partner")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No EDI Partner.';
                }
                field("Error in Lines"; Rec."Error in Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error in Lines.';
                }
                field("EAN Not Existing"; Rec."EAN Not Existing")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Not Existing.';
                }
                field("Order Quantity not Valid"; Rec."Order Quantity not Valid")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity not Valid.';
                }
                field("No Process EDI Partner"; Rec."No Process EDI Partner")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Process EDI Partner.';
                }
                field("Model Status"; Rec."Model Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Model Status.';
                }
                field("Document Copy"; Rec."Document Copy")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Copy.';
                }
            }
            group("IN PRICAT")
            {
                field("IN PRICAT No Colours"; Rec."IN PRICAT No Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Colours.';
                }
                field("IN PRICAT No Vendor Item Descr"; Rec."IN PRICAT No Vendor Item Descr")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Vendor Item Descr.';
                }
                field("IN PRICAT No Vendor Item No."; Rec."IN PRICAT No Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Vendor Item No.';
                }
                field("IN PRICAT No Colour Conversion"; Rec."IN PRICAT No Colour Conversion")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Colour Conversion.';
                }
                field("IN PRICAT No Item C Conversion"; Rec."IN PRICAT No Item C Conversion")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Item C Conversion.';
                }
                field("IN PRICAT No Size Conversion"; Rec."IN PRICAT No Size Conversion")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Size Conversion.';
                }
                field("IN PRICAT No Season Conversion"; Rec."IN PRICAT No Season Conversion")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Season Conversion.';
                }
                field("IN PRICAT No Brand Conversion"; Rec."IN PRICAT No Brand Conversion")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Brand Conversion.';
                }
                field("IN PRICAT EAN Diff. V. Item No"; Rec."IN PRICAT EAN Diff. V. Item No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT EAN Diff. V. Item No.';
                }
                field("IN PRICAT No Purchase Price"; Rec."IN PRICAT No Purchase Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Purchase Price.';
                }
                field("IN PRICAT No Gr. Sales Price"; Rec."IN PRICAT No Gr. Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Gr. Sales Price.';
                }
                field("IN PRICAT No Tariff Number"; Rec."IN PRICAT No Tariff Number")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT No Tariff Number.';
                }
                field("IN PRICAT Item Variant Exist."; Rec."IN PRICAT Item Variant Exist.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT Item Variant Exist.';
                }
            }
            group("IN ORDRSP")
            {
                field("IN ORDRSP Currency Not Valid"; Rec."IN ORDRSP Currency Not Valid")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDRSP Currency Not Valid.';
                }
                field("IN ORDRSP Date not valid"; Rec."IN ORDRSP Date not valid")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDRSP Date not valid.';
                }
                field("IN ORDRSP Ship. Date not Valid"; Rec."IN ORDRSP Ship. Date not Valid")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDRSP Ship. Date not Valid.';
                }
                field("IN ORDRSP Net Price not valid"; Rec."IN ORDRSP Net Price not valid")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDRSP Net Price not valid.';
                }
                field("IN ORDRSP Sug. Ret. Pri. nVali"; Rec."IN ORDRSP Sug. Ret. Pri. nVali")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDRSP Sug. Ret. Pri. nVali.';
                }
            }
            group("IN DESADV")
            {
                field("IN DESADV Del. Rcpt. Date nVal"; Rec."IN DESADV Del. Rcpt. Date nVal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV Del. Rcpt. Date nVal.';
                }
                field("IN DESADV Existing Whse. Rcpt."; Rec."IN DESADV Existing Whse. Rcpt.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV Existing Whse. Rcpt.';
                }
                field("IN DESADV Existing Po.Wh.Rcpt."; Rec."IN DESADV Existing Po.Wh.Rcpt.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV Existing Po.Wh.Rcpt.';
                }
                field("IN DESADV Order Date nVali"; Rec."IN DESADV Order Date nVali")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV Order Date nVali.';
                }
            }
            group("IN SLSRPT")
            {
                field("IN SLSRPT S. Pd. Start n. val."; Rec."IN SLSRPT S. Pd. Start n. val.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN SLSRPT S. Pd. Start n. val.';
                }
                field("IN SLSRPT S. Pd. End n. val."; Rec."IN SLSRPT S. Pd. End n. val.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN SLSRPT S. Pd. End n. val.';
                }
                field("IN SLSRPT Curr. Code n. val."; Rec."IN SLSRPT Curr. Code n. val.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN SLSRPT Curr. Code n. val.';
                }
                field("IN SLSRPT Sales Quty n. val."; Rec."IN SLSRPT Sales Quty n. val.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN SLSRPT Sales Quty n. val.';
                }
                field("IN SLSRPT R. Gr. S. Pr n. val."; Rec."IN SLSRPT R. Gr. S. Pr n. val.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN SLSRPT R. Gr. S. Pr n. val.';
                }
            }
            group("IN INVRPT")
            {
                field("IN INVRPT No Valid ID Receiver"; Rec."IN INVRPT No Valid ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid ID Receiver.';
                }
                field("IN INVRPT No Valid Doc. Type"; Rec."IN INVRPT No Valid Doc. Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid Doc. Type.';
                }
                field("IN INVRPT No Valid Ph. In. Dat"; Rec."IN INVRPT No Valid Ph. In. Dat")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid Ph. In. Dat.';
                }
                field("IN INVRPT No Valid Ph. In. Loc"; Rec."IN INVRPT No Valid Ph. In. Loc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid Ph. In. Loc.';
                }
                field("IN INVRPT No Valid Ph. In. Qty"; Rec."IN INVRPT No Valid Ph. In. Qty")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid Ph. In. Qty.';
                }
                field("IN INVRPT No Valid Tr. Se. Loc"; Rec."IN INVRPT No Valid Tr. Se. Loc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid Tr. Se. Loc.';
                }
                field("IN INVRPT No Valid Tr. Re. Loc"; Rec."IN INVRPT No Valid Tr. Re. Loc")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid Tr. Re. Loc.';
                }
                field("IN INVRPT No Valid Tr. Date"; Rec."IN INVRPT No Valid Tr. Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid Tr. Date.';
                }
                field("IN INVRPT No Valid Tr. Qty"; Rec."IN INVRPT No Valid Tr. Qty")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVRPT No Valid Tr. Qty.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        BETFNLicenseCheckMgt.CheckLicense();

        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}