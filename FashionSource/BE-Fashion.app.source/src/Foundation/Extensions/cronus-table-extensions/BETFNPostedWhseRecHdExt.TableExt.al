/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407875 "BET FN Posted Whse Rec Hd Ext" extends "Posted Whse. Receipt Header"
{
    // Fashion [edi],IC
    // 
    //                      Key Whse. Receipt No.,Created from IN DESADV,Send as RECADV,Vendor Shipment No. angelegt
    //                   - Field 5079298 Boats Name renamed to Transport Reference (Name of Ship, Flight No., etc.)
    //                   - Field 5079309 Tariff Number renamed to Customs Registration No.
    // Fashion CLI 06.04.16 Prüfung Lagermitarbeiter
    //                     - Key 4 angepasst statt: Whse. Receipt No.,Created From IN DESADV,Send as RECADV,Vendor Shipment No. -> Whse. Receipt No.,Source Type,Vendor Shipment No.
    //                                       - FN-Code in COD5079433 ausgelagert
    //                        - OnInsert() in COD5407784 ausgelagert

    fields
    {
        field(5079291; "BET FN Vendor No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        field(5079292; "BET FN Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("BET FN Vendor No")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079293; "BET FN Shipping Agent Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            TableRelation = "Shipping Agent";
        }
        field(5079294; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
        field(5079296; "BET FN Vendor Invoice No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Invoice No.';
            ToolTip = 'Specifies the Vendor Invoice No.';
        }
        #region [advice]
        field(5079298; "BET FN Transport Reference"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Reference';
            ToolTip = 'Specifies the Transport Reference.';
        }
        field(5079299; "BET FN Estimated Time Of Dep"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Est. Time of Departure ETD';
            ToolTip = 'Specifies the "Est. Time of Departure ETD".';
        }
        field(5079300; "BET FN Port Of Departure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Port of Departure';
            TableRelation = "Entry/Exit Point";
            ToolTip = 'Specifies the Port of Departure.';
        }
        field(5079301; "BET FN Port Of Arrival"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Port of Arrival';
            TableRelation = "Entry/Exit Point";
            ToolTip = 'Specifies the Port of Arrival.';
        }
        field(5079302; "BET FN Estimated Time Of Arriv"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Estimated Time of Arrival ETA';
            ToolTip = 'Specifies the "Estimated Time of Arrival ETA".';
        }
        field(5079303; "BET FN Bill Of Freight No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading No.';
            ToolTip = 'Specifies the Bill of Lading No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#50581 Replaced - field will be replaced with field 5079452 "BET FN Bill of Lading No." (Code[50])';
            ObsoleteTag = '29.0';
        }
        field(5079304; "BET FN Container No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Information Container No.';
            ToolTip = 'Specifies the Container No.';
        }
        field(5079305; "BET FN No Of Boxes"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'No. of Boxes';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the number of Boxes.';
        }
        field(5079306; "BET FN Type Of Shipment"; Enum "BET FN Whse Rcpt Type of Shpt.")
        {
            DataClassification = CustomerContent;
            Caption = 'Type of Shipment';
            ToolTip = 'Specifies the Type of Shipment.';
        }
        field(5079307; "BET FN Unit Volume"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Volume (m³)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Unit Volume.';
        }
        field(5079308; "BET FN Weight"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Weight (kg)';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Weight.';
        }
        field(5079309; "BET FN Customers Regn No"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Customs Registration No.';
            ToolTip = 'Specifies the Customs Registration No.';
        }
        field(5079310; "BET FN Container Type"; Option)
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
            ObsoleteTag = '27.4';
            DataClassification = CustomerContent;
            Caption = 'Containertyp';
            OptionCaption = ' ,20ft Container,40ft Container,40ft High Cube,LCL';
            OptionMembers = " ","20ft Container","40ft Container","40ft High Cube",LCL;
            ToolTip = 'Specifies the Container Type.';
        }
        field(5079311; "BET FN Transport Method"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transport Method';
            TableRelation = "Transport Method";
            ToolTip = 'Specifies the Transport Method.';
        }
        field(5079312; "BET FN Destination Type"; Enum Microsoft.Warehouse.Request."Warehouse Destination Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Type';
            ToolTip = 'Specifies the Destination Type.';
        }
        field(5079313; "BET FN Destination No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination No.';
            TableRelation = if ("BET FN Destination Type" = const(Customer)) Customer."No."
            else
            if ("BET FN Destination Type" = const(Vendor)) Vendor."No."
            else
            if ("BET FN Destination Type" = const(Location)) Location.Code;
            ToolTip = 'Specifies the Destination No.';
        }
        field(5079314; "BET FN Destination Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Destination Name';
            Editable = false;
            ToolTip = 'Specifies the Destination Name.';
        }
        field(5079315; "BET FN Transport Method Desc"; Text[100])
        {

            CalcFormula = lookup("Transport Method".Description where(Code = field("BET FN Transport Method")));
            Caption = 'Transport Method Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Description of the Transport Method.';
        }
        #endregion [advice]
        field(5079442; "BET FN Total Quantity"; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("Posted Whse. Receipt Line".Quantity where("No." = field("No.")));
            Caption = 'Total Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Quantity.';
        }
        field(5079443; "BET FN Total Amount"; Decimal)
        {
            CalcFormula = sum("Posted Whse. Receipt Line"."BET FN Amount" where("No." = field("No.")));
            Caption = 'Total Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Amount.';
        }
        field(5079444; "BET FN Total Amount LCY"; Decimal)
        {
            CalcFormula = sum("Posted Whse. Receipt Line"."BET FN Amount LCY" where("No." = field("No.")));
            Caption = 'Total Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Total Amount (LCY).';
        }
        field(5079448; "BET FN Expected Receipt Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Expected Receipt Date';
            ToolTip = 'Specifies the Expected Receipt Date.';
        }
        #region [advice]
        field(5079449; "BET FN Create Advice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Advice';
        }
        #endregion [advice]
        field(5079450; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(5079452; "BET FN Bill of Lading No."; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill of Lading No.';
            ToolTip = 'Specifies the Bill of Lading No.';
            AllowInCustomizations = AsReadOnly;
        }
        #region [advice]
        field(5079480; "BET FN Advice Created"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created';
            ToolTip = 'Specifies if the advice doument is created.';
        }
        field(5079481; "BET FN Advice Created From"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created from';
            TableRelation = User;
        }
        field(5079482; "BET FN Advice Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created Date';
            ToolTip = 'Specifies the creation date of the advice document.';
        }
        field(5079483; "BET FN Advice Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Advice Created Time';
        }
        field(5079484; "BET FN Advice No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Advice No.';
            TableRelation = "BET FN Advice Header"."No." where("No." = field("BET FN Advice No"));
            ToolTip = 'Specifies the Advice No.';
        }
        #endregion [advice]
        field(5079485; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
            Editable = false;
            ToolTip = 'Specifies if the record is canceled.';
        }
        #region [intercompany]
        field(5232600; "BET FN Crtd Frm ICInbx Transac"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IC Inbox Trans.';
        }
        field(5232601; "BET FN Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Editable = false;
        }
        field(5079200; "BET FN Source IC Partner"; Code[20])
        {
            Caption = 'BET FN Source IC Partner';
            DataClassification = CustomerContent;
            TableRelation = "IC Partner";
        }
        #endregion [intercompany]
        field(5407700; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(5407701; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        #region [package-preacquisition]
        field(5407751; "BET FN Whse. Rcpt. Freight No."; Code[20])
        {
            Caption = 'Warehouse Receipt Freight No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Whse. Rcpt. Freight H.";
        }
        #endregion [package-preacquisition]
        field(5407753; "BET FN Container Type 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Container Type';
            TableRelation = "BET FN Container Type";
            ToolTip = 'Specifies the Container Type.';
            AllowInCustomizations = AsReadOnly;
        }
    }

    keys
    {

#pragma warning disable AS0098
        key(BET_FN_Key5; "BET FN Source No", "BET FN Source Subtype", "BET FN Source Type")
#pragma warning restore AS0098
        {
        }

#pragma warning disable AS0098
        key(BET_FN_Key6; "BET FN Whse. Rcpt. Freight No.")
#pragma warning restore AS0098
        {
        }
    }

    trigger OnBeforeDelete()
    var
        PostWhseDelete: Codeunit "BET FN Post Whse Delete";
    begin
        PostWhseDelete.IsWhseRcptDeletionAllowed("Posting Date");
    end;
}
