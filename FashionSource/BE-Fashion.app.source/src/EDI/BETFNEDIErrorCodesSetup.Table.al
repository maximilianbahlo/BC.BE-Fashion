/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407704 "BET FN EDI Error Codes Setup"
{

    Caption = 'EDI Error Codes Setup';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[10])
        {
            NotBlank = true;
        }
        field(10; "EAN not Valid"; Code[10])
        {
            Caption = 'EAN invalid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the EAN not Valid.';
        }
        field(11; "No Internal Participant"; Code[10])
        {
            Caption = 'No Internal Participant';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the No Internal Participant.';
        }
        field(12; "No EDI Partner"; Code[10])
        {
            Caption = 'No EDI Partner';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the No EDI Partner.';
        }
        field(13; "No Process"; Code[10])
        {
            Caption = 'No Process';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies if line should not be processed.';
        }
        field(14; "Error in Lines"; Code[10])
        {
            Caption = 'Error in Lines';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the Error in Lines.';
        }
        field(15; "Default Error Code"; Code[10])
        {
            Caption = 'Default Error Code';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the Default Error Code.';
        }
        field(16; "EAN Not Existing"; Code[10])
        {
            Caption = 'EAN does not exist';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the EAN Not Existing.';
        }
        field(17; "Order Quantity not Valid"; Code[10])
        {
            Caption = 'Order Quantity not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the Order Quantity not Valid.';
        }
        field(18; "No Process EDI Partner"; Code[10])
        {
            Caption = 'No Process EDI Partner';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the No Process EDI Partner.';
        }
        field(19; "Model Status"; Code[10])
        {
            Caption = 'Model Status';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the Model Status.';
        }
        field(20; "Document Copy"; Code[10])
        {
            Caption = 'Document Copy';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = filter(" "));
            ToolTip = 'Specifies the Document Copy.';
        }
        field(100; "IN PRICAT No Colours"; Code[10])
        {
            Caption = 'IN PRICAT no Colours';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Colours.';
        }
        field(101; "IN PRICAT No Vendor Item Descr"; Code[10])
        {
            Caption = 'IN PRICAT no Vendor Item Description';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Vendor Item Descr.';
        }
        field(102; "IN PRICAT No Vendor Item No."; Code[10])
        {
            Caption = 'IN PRICAT no Vendor Item No.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Vendor Item No.';
        }
        field(103; "IN PRICAT No Colour Conversion"; Code[10])
        {
            Caption = 'IN PRICAT no Colour Conversion';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Colour Conversion.';
        }
        field(104; "IN PRICAT No Item C Conversion"; Code[10])
        {
            Caption = 'IN PRICAT no Item C Conversion';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Item C Conversion.';
        }
        field(105; "IN PRICAT No Size Conversion"; Code[10])
        {
            Caption = 'IN PRICAT no Size Conversion';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Size Conversion.';
        }
        field(106; "IN PRICAT No Season Conversion"; Code[10])
        {
            Caption = 'IN PRICAT no Season Conversion';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Season Conversion.';
        }
        field(107; "IN PRICAT No Brand Conversion"; Code[10])
        {
            Caption = 'IN PRICAT no Season Conversion';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Brand Conversion.';
        }
        field(108; "IN PRICAT EAN Diff. V. Item No"; Code[10])
        {
            Caption = 'IN PRICAT EAN Diff. Vendor Item No';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT EAN Diff. V. Item No.';
        }
        field(109; "IN PRICAT No Purchase Price"; Code[10])
        {
            Caption = 'IN PRICAT no Purchase Price';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Purchase Price.';
        }
        field(110; "IN PRICAT No Gr. Sales Price"; Code[10])
        {
            Caption = 'IN PRICAT no Gr. Sales Price';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Gr. Sales Price.';
        }
        field(111; "IN PRICAT No Tariff Number"; Code[10])
        {
            Caption = 'IN PRICAT no Tariff Number';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT No Tariff Number.';
        }
        field(112; "IN PRICAT Item Variant Exist."; Code[10])
        {
            Caption = 'IN PRICAT Item Variant Exist.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
            ToolTip = 'Specifies the IN PRICAT Item Variant Exist.';
        }
        field(113; "IN PRICAT No Corr. Price Der."; Code[10])
        {
            Caption = 'IN PRICAT no Corr. Price Der.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN PRICAT"));
        }
        field(200; "IN ORDRSP Ship. Date not Valid"; Code[10])
        {
            Caption = 'IN ORDRSP Ship. Date not valid';
            ToolTip = 'Specifies the IN ORDRSP Ship. Date not Valid.';
        }
        field(201; "IN ORDRSP Currency Not Valid"; Code[10])
        {
            Caption = 'IN ORDRSP Currency not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN ORDRSP"));
            ToolTip = 'Specifies the IN ORDRSP Currency Not Valid.';
        }
        field(202; "IN ORDRSP Date not valid"; Code[10])
        {
            Caption = 'IN ORDRSP Date not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN ORDRSP"));
            ToolTip = 'Specifies the IN ORDRSP Date not valid.';
        }
        field(203; "IN ORDRSP Net Price not valid"; Code[10])
        {
            Caption = 'IN ORDRSP Net Price not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN ORDRSP"));
            ToolTip = 'Specifies the IN ORDRSP Net Price not valid.';
        }
        field(204; "IN ORDRSP Sug. Ret. Pri. nVali"; Code[10])
        {
            Caption = 'IN ORDRSP Suggested Retail Price not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN ORDRSP"));
            ToolTip = 'Specifies the IN ORDRSP Sug. Ret. Pri. nVali.';
        }
        field(300; "IN DESADV Del. Rcpt. Date nVal"; Code[10])
        {
            Caption = 'IN DESADV Delivery Receipt Date not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN DESADV"));
            ToolTip = 'Specifies the IN DESADV Del. Rcpt. Date nVal.';
        }
        field(301; "IN DESADV Existing Whse. Rcpt."; Code[10])
        {
            Caption = 'IN DESADV Existing Whse. Rcpt.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN DESADV"));
            ToolTip = 'Specifies the IN DESADV Existing Whse. Rcpt.';
        }
        field(302; "IN DESADV Existing Po.Wh.Rcpt."; Code[10])
        {
            Caption = 'IN DESADV Existing Post. Whse. Receipt';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN DESADV"));
            ToolTip = 'Specifies the IN DESADV Existing Po.Wh.Rcpt.';
        }
        field(303; "IN DESADV Order Date nVali"; Code[10])
        {
            Caption = 'IN DESADV Order Date not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN DESADV"));
            ToolTip = 'Specifies the IN DESADV Order Date nVali.';
        }
        field(400; "IN SLSRPT S. Pd. Start n. val."; Code[10])
        {
            Caption = 'IN SLSRPT S. Pd. Start n. val.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN SLSRPT"));
            ToolTip = 'Specifies the IN SLSRPT S. Pd. Start n. val.';
        }
        field(401; "IN SLSRPT S. Pd. End n. val."; Code[10])
        {
            Caption = 'IN SLSRPT S. Pd. End n. val.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN SLSRPT"));
            ToolTip = 'Specifies the IN SLSRPT S. Pd. End n. val.';
        }
        field(402; "IN SLSRPT Curr. Code n. val."; Code[10])
        {
            Caption = 'IN SLSRPT S. Pd. End n. val.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN SLSRPT"));
            ToolTip = 'Specifies the IN SLSRPT Curr. Code n. val.';
        }
        field(403; "IN SLSRPT Sales Quty n. val."; Code[10])
        {
            Caption = 'IN SLSRPT S. Pd. End n. val.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN SLSRPT"));
            ToolTip = 'Specifies the IN SLSRPT Sales Quty n. val.';
        }
        field(404; "IN SLSRPT R. Gr. S. Pr n. val."; Code[10])
        {
            Caption = 'IN SLSRPT S. Pd. End n. val.';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN SLSRPT"));
            ToolTip = 'Specifies the IN SLSRPT R. Gr. S. Pr n. val.';
        }
        field(500; "IN INVRPT No Valid ID Receiver"; Code[10])
        {
            Caption = 'IN INVRPT no valid ID Receiver';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid ID Receiver.';
        }
        field(501; "IN INVRPT No Valid Doc. Type"; Code[10])
        {
            Caption = 'IN INVRPT no valid Doc. Type';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid Doc. Type.';
        }
        field(502; "IN INVRPT No Valid Ph. In. Dat"; Code[10])
        {
            Caption = 'IN INVRPT no valid Ph. In. Dat';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid Ph. In. Dat.';
        }
        field(503; "IN INVRPT No Valid Ph. In. Loc"; Code[10])
        {
            Caption = 'IN INVRPT no valid Ph. In. Loc';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid Ph. In. Loc.';
        }
        field(504; "IN INVRPT No Valid Tr. Se. Loc"; Code[10])
        {
            Caption = 'IN INVRPT no valid Tr. Se. Loc';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid Tr. Se. Loc.';
        }
        field(505; "IN INVRPT No Valid Tr. Re. Loc"; Code[10])
        {
            Caption = 'IN INVRPT no valid Tr. Re. Loc';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid Tr. Re. Loc.';
        }
        field(506; "IN INVRPT No Valid Tr. Date"; Code[10])
        {
            Caption = 'IN INVRPT no valid Tr. Date';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid Tr. Date.';
        }
        field(507; "IN INVRPT No Valid Ph. In. Qty"; Code[10])
        {
            Caption = 'IN INVRPT no valid Ph. In. Qty';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid Ph. In. Qty.';
        }
        field(508; "IN INVRPT No Valid Tr. Qty"; Code[10])
        {
            Caption = 'IN INVRPT no valid Tr. Qty';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN INVRPT"));
            ToolTip = 'Specifies the IN INVRPT No Valid Tr. Qty.';
        }
        field(600; "IN ORDERS Date Not Valid"; Code[10])
        {
            Caption = 'IN ORDERS Date not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN ORDERS"));
        }
        field(601; "IN ORDERS ID Receiver NotValid"; Code[10])
        {
            Caption = 'IN ORDERS ID Receiver n. valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN ORDERS"));
        }
        field(602; "IN ORDERS ID Sender Not Valid"; Code[10])
        {
            Caption = 'IN ORDERS ID Sender not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN ORDERS"));
        }
        field(603; "IN ORDERS GLN Not Valid"; Code[10])
        {
            Caption = 'IN ORDERS GLN not valid';
            TableRelation = "BET FN EDI Error Codes" where("Message Type" = const("IN ORDERS"));
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    begin
#pragma warning disable LC0048
        Error('Not allowed.');
#pragma warning restore LC0048
    end;
}