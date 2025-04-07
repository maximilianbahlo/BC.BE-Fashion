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
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Default Error Code"; Rec."Default Error Code")
                {
                }
                field("No Process"; Rec."No Process")
                {
                }
                field("EAN not Valid"; Rec."EAN not Valid")
                {
                }
                field("No Internal Participant"; Rec."No Internal Participant")
                {
                }
                field("No EDI Partner"; Rec."No EDI Partner")
                {
                }
                field("Error in Lines"; Rec."Error in Lines")
                {
                }
                field("EAN Not Existing"; Rec."EAN Not Existing")
                {
                }
                field("Order Quantity not Valid"; Rec."Order Quantity not Valid")
                {
                }
                field("No Process EDI Partner"; Rec."No Process EDI Partner")
                {
                }
                field("Model Status"; Rec."Model Status")
                {
                }
                field("Document Copy"; Rec."Document Copy")
                {
                }
            }
            group("IN PRICAT")
            {
                field("IN PRICAT No Colours"; Rec."IN PRICAT No Colours")
                {
                }
                field("IN PRICAT No Vendor Item Descr"; Rec."IN PRICAT No Vendor Item Descr")
                {
                }
                field("IN PRICAT No Vendor Item No."; Rec."IN PRICAT No Vendor Item No.")
                {
                }
                field("IN PRICAT No Colour Conversion"; Rec."IN PRICAT No Colour Conversion")
                {
                }
                field("IN PRICAT No Item C Conversion"; Rec."IN PRICAT No Item C Conversion")
                {
                }
                field("IN PRICAT No Size Conversion"; Rec."IN PRICAT No Size Conversion")
                {
                }
                field("IN PRICAT No Season Conversion"; Rec."IN PRICAT No Season Conversion")
                {
                }
                field("IN PRICAT No Brand Conversion"; Rec."IN PRICAT No Brand Conversion")
                {
                }
                field("IN PRICAT EAN Diff. V. Item No"; Rec."IN PRICAT EAN Diff. V. Item No")
                {
                }
                field("IN PRICAT No Purchase Price"; Rec."IN PRICAT No Purchase Price")
                {
                }
                field("IN PRICAT No Gr. Sales Price"; Rec."IN PRICAT No Gr. Sales Price")
                {
                }
                field("IN PRICAT No Tariff Number"; Rec."IN PRICAT No Tariff Number")
                {
                }
                field("IN PRICAT Item Variant Exist."; Rec."IN PRICAT Item Variant Exist.")
                {
                }
            }
            group("IN ORDRSP")
            {
                field("IN ORDRSP Currency Not Valid"; Rec."IN ORDRSP Currency Not Valid")
                {
                }
                field("IN ORDRSP Date not valid"; Rec."IN ORDRSP Date not valid")
                {
                }
                field("IN ORDRSP Ship. Date not Valid"; Rec."IN ORDRSP Ship. Date not Valid")
                {
                }
                field("IN ORDRSP Net Price not valid"; Rec."IN ORDRSP Net Price not valid")
                {
                }
                field("IN ORDRSP Sug. Ret. Pri. nVali"; Rec."IN ORDRSP Sug. Ret. Pri. nVali")
                {
                }
            }
            group("IN DESADV")
            {
                field("IN DESADV Del. Rcpt. Date nVal"; Rec."IN DESADV Del. Rcpt. Date nVal")
                {
                }
                field("IN DESADV Existing Whse. Rcpt."; Rec."IN DESADV Existing Whse. Rcpt.")
                {
                }
                field("IN DESADV Existing Po.Wh.Rcpt."; Rec."IN DESADV Existing Po.Wh.Rcpt.")
                {
                }
                field("IN DESADV Order Date nVali"; Rec."IN DESADV Order Date nVali")
                {
                }
            }
            group("IN SLSRPT")
            {
                field("IN SLSRPT S. Pd. Start n. val."; Rec."IN SLSRPT S. Pd. Start n. val.")
                {
                }
                field("IN SLSRPT S. Pd. End n. val."; Rec."IN SLSRPT S. Pd. End n. val.")
                {
                }
                field("IN SLSRPT Curr. Code n. val."; Rec."IN SLSRPT Curr. Code n. val.")
                {
                }
                field("IN SLSRPT Sales Quty n. val."; Rec."IN SLSRPT Sales Quty n. val.")
                {
                }
                field("IN SLSRPT R. Gr. S. Pr n. val."; Rec."IN SLSRPT R. Gr. S. Pr n. val.")
                {
                }
            }
            group("IN INVRPT")
            {
                field("IN INVRPT No Valid ID Receiver"; Rec."IN INVRPT No Valid ID Receiver")
                {
                }
                field("IN INVRPT No Valid Doc. Type"; Rec."IN INVRPT No Valid Doc. Type")
                {
                }
                field("IN INVRPT No Valid Ph. In. Dat"; Rec."IN INVRPT No Valid Ph. In. Dat")
                {
                }
                field("IN INVRPT No Valid Ph. In. Loc"; Rec."IN INVRPT No Valid Ph. In. Loc")
                {
                }
                field("IN INVRPT No Valid Ph. In. Qty"; Rec."IN INVRPT No Valid Ph. In. Qty")
                {
                }
                field("IN INVRPT No Valid Tr. Se. Loc"; Rec."IN INVRPT No Valid Tr. Se. Loc")
                {
                }
                field("IN INVRPT No Valid Tr. Re. Loc"; Rec."IN INVRPT No Valid Tr. Re. Loc")
                {
                }
                field("IN INVRPT No Valid Tr. Date"; Rec."IN INVRPT No Valid Tr. Date")
                {
                }
                field("IN INVRPT No Valid Tr. Qty"; Rec."IN INVRPT No Valid Tr. Qty")
                {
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