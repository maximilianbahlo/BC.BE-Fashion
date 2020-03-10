page 5407755 "EDI Error Codes Setup"
{
    Caption = 'EDI Error Codes Setup';
    PageType = Card;
    SourceTable = "EDI Error Codes Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Default Error Code"; "Default Error Code")
                {
                }
                field("No Process"; "No Process")
                {
                }
                field("EAN not Valid"; "EAN not Valid")
                {
                }
                field("No Internal Participant"; "No Internal Participant")
                {
                }
                field("No EDI Partner"; "No EDI Partner")
                {
                }
                field("Error in Lines"; "Error in Lines")
                {
                }
                field("EAN Not Existing"; "EAN Not Existing")
                {
                }
                field("Order Quantity not Valid"; "Order Quantity not Valid")
                {
                }
                field("No Process EDI Partner"; "No Process EDI Partner")
                {
                }
                field("Model Status"; "Model Status")
                {
                }
                field("Document Copy"; "Document Copy")
                {
                }
            }
            group("IN PRICAT")
            {
                field("IN PRICAT No Colours"; "IN PRICAT No Colours")
                {
                }
                field("IN PRICAT No Vendor Item Descr"; "IN PRICAT No Vendor Item Descr")
                {
                }
                field("IN PRICAT No Vendor Item No."; "IN PRICAT No Vendor Item No.")
                {
                }
                field("IN PRICAT No Colour Conversion"; "IN PRICAT No Colour Conversion")
                {
                }
                field("IN PRICAT No Item C Conversion"; "IN PRICAT No Item C Conversion")
                {
                }
                field("IN PRICAT No Size Conversion"; "IN PRICAT No Size Conversion")
                {
                }
                field("IN PRICAT No Season Conversion"; "IN PRICAT No Season Conversion")
                {
                }
                field("IN PRICAT No Brand Conversion"; "IN PRICAT No Brand Conversion")
                {
                }
                field("IN PRICAT EAN Diff. V. Item No"; "IN PRICAT EAN Diff. V. Item No")
                {
                }
                field("IN PRICAT No Purchase Price"; "IN PRICAT No Purchase Price")
                {
                }
                field("IN PRICAT No Gr. Sales Price"; "IN PRICAT No Gr. Sales Price")
                {
                }
                field("IN PRICAT No Tariff Number"; "IN PRICAT No Tariff Number")
                {
                }
                field("IN PRICAT Item Variant Exist."; "IN PRICAT Item Variant Exist.")
                {
                }
            }
            group("IN ORDRSP")
            {
                field("IN ORDRSP Currency Not Valid"; "IN ORDRSP Currency Not Valid")
                {
                }
                field("IN ORDRSP Date not valid"; "IN ORDRSP Date not valid")
                {
                }
                field("IN ORDRSP Ship. Date not Valid"; "IN ORDRSP Ship. Date not Valid")
                {
                }
                field("IN ORDRSP Net Price not valid"; "IN ORDRSP Net Price not valid")
                {
                }
                field("IN ORDRSP Sug. Ret. Pri. nVali"; "IN ORDRSP Sug. Ret. Pri. nVali")
                {
                }
            }
            group("IN DESADV")
            {
                field("IN DESADV Del. Rcpt. Date nVal"; "IN DESADV Del. Rcpt. Date nVal")
                {
                }
                field("IN DESADV Existing Whse. Rcpt."; "IN DESADV Existing Whse. Rcpt.")
                {
                }
                field("IN DESADV Existing Po.Wh.Rcpt."; "IN DESADV Existing Po.Wh.Rcpt.")
                {
                }
                field("IN DESADV Order Date nVali"; "IN DESADV Order Date nVali")
                {
                }
            }
            group("IN SLSRPT")
            {
                field("IN SLSRPT S. Pd. Start n. val."; "IN SLSRPT S. Pd. Start n. val.")
                {
                }
                field("IN SLSRPT S. Pd. End n. val."; "IN SLSRPT S. Pd. End n. val.")
                {
                }
                field("IN SLSRPT Curr. Code n. val."; "IN SLSRPT Curr. Code n. val.")
                {
                }
                field("IN SLSRPT Sales Quty n. val."; "IN SLSRPT Sales Quty n. val.")
                {
                }
                field("IN SLSRPT R. Gr. S. Pr n. val."; "IN SLSRPT R. Gr. S. Pr n. val.")
                {
                }
            }
            group("IN INVRPT")
            {
                field("IN INVRPT No Valid ID Receiver"; "IN INVRPT No Valid ID Receiver")
                {
                }
                field("IN INVRPT No Valid Doc. Type"; "IN INVRPT No Valid Doc. Type")
                {
                }
                field("IN INVRPT No Valid Ph. In. Dat"; "IN INVRPT No Valid Ph. In. Dat")
                {
                }
                field("IN INVRPT No Valid Ph. In. Loc"; "IN INVRPT No Valid Ph. In. Loc")
                {
                }
                field("IN INVRPT No Valid Ph. In. Qty"; "IN INVRPT No Valid Ph. In. Qty")
                {
                }
                field("IN INVRPT No Valid Tr. Se. Loc"; "IN INVRPT No Valid Tr. Se. Loc")
                {
                }
                field("IN INVRPT No Valid Tr. Re. Loc"; "IN INVRPT No Valid Tr. Re. Loc")
                {
                }
                field("IN INVRPT No Valid Tr. Date"; "IN INVRPT No Valid Tr. Date")
                {
                }
                field("IN INVRPT No Valid Tr. Qty"; "IN INVRPT No Valid Tr. Qty")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if not Get() then begin
            Init();
            Insert();
        end;
    end;
}

