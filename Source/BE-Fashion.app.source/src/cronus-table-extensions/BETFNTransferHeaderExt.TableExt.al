/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232703 "BET FN Transfer Header Ext" extends "Transfer Header"
{
    // Fashion NOS (Feld 5079250 umbenannt)
    // Fashion WHS
    // 
    // BEDAV USC 14.11.14 nur bei stellplatzgeführten Lagerorten muss keine Prüfung auf "Transfer-from Location" <> "Transfer-to Location" erfolgen
    // BEDAV SF 20.03.15 new fkt GetLastScannInformation
    // BEDAV CZ 22.04.15 Geschäftsbuchungsgruppe aus Fashion Setup
    // BEDAV SF 27.04.15 new fkt GetCompletlyInventory, GetAvailableQuantityWithItemFilter,InsertTransferLineFromItemNo2
    // BEDAV SF 28.04.15 Anp. 27.04.15
    // BEDAV TK 02.09.2015 Ticket 254
    // BEDAV USC 27.10.15 Anpassung an neues Farbdatenmodell
    // FN BEDAV TJ 08.02.17 new field 5232668
    // 
    // BE.Terna FN FL 20.03.17 Feld 5232650 gelöscht und zugehörige Fkt. / Programmierungen auf FN Standard Feld 5407541f verschoben
    // beterna DAN 28.09.17 #1011 Anpassung Identnummern in GetLastScanInformation_FN
    // BEterna TK #1143 28.05.18 BEGIN end ergänzt
    // beterna CLI 12.11.2018 #1238 Filter auf Typ Lagerbestand in Fkt. GetCompletlyInventory_FN ergänzt
    // beterna CLI 24.07.2019 Neues Feld 5407544 Post as Sales.
    // beterna CLI 02.08.19 Code-Isolierung: Funktionsaufrufe angepasst
    // beterna CLI 02.08.19 Code-Isolierung: - FN-Funktionen in COD5079405 "Transfer Header Functions" ausgelagert:
    //                                                   - GetLastScannInformation_FN
    //                                                   - GetCompletlyInventory_FN
    //                                                   - GetAvailableQuantityWithItemFilter_FN
    //                                                   - InsertTransferLineFromItemNo2_FN
    //                                       - FN-Funktion "PrintRecords_FN" aufgrund Nichtverwendung gelöscht
    // beterna KWE 19.08.2019 - "UpdateTransLines" FN-Code in COD5079405 ausgelagert
    // beterna KWE 06.09.2019 - "DeleteOneTransferOrder" FN-Code entfernt
    // beterna KWE 28.01.2020 - "OnBeforeShouldDeleteOneTransferOrder" angelegt

    fields
    {
        #region [nos]
        field(5079250; "BET FN From Rplnsht Doc No"; Code[20])
        {

            Caption = 'From Replenishment Doc.-No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        #endregion [nos]
        field(5232651; "BET FN Creation From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From User';
            ToolTip = 'Specifies the value of the Created From User field.';
        }
        field(5232652; "BET FN Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
            ToolTip = 'Specifies the value of the Creation Date field.';
        }
        field(5232653; "BET FN Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
            ToolTip = 'Specifies the value of the Creation Time field.';
        }
        field(5232654; "BET FN Picking Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Picking Status';
            OptionCaption = 'Ready,In Transit,Binned';
            OptionMembers = Ready,"In Transit",Binned;
        }
        field(5232655; "BET FN Completed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Completed';
        }
        field(5232657; "BET FN Shipping No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping No.';
            ObsoleteState = Pending;
            ObsoleteReason = '#35273 Pending removal - field will be removed in the future. Use the Shipment No. field instead.';
            ObsoleteTag = '25.1';

        }
        field(5232658; "BET FN Receiving No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Receiving No.';
        }
        field(5232659; "BET FN Quantity Received"; Decimal)
        {
            CalcFormula = sum("Transfer Line"."Quantity Received" where("Document No." = field("No."),
                                                                         "Derived From Line No." = const(0)));
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of the items that are already received.';
        }
        field(5232660; "BET FN Outstanding Quantity"; Decimal)
        {
            CalcFormula = sum("Transfer Line"."Outstanding Quantity" where("Document No." = field("No."),
                                                                            "Derived From Line No." = const(0)));
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of the items that remains to be shipped.';
        }
        field(5232661; "BET FN Quantity Shipped"; Decimal)
        {

            CalcFormula = sum("Transfer Line"."Quantity Shipped" where("Document No." = field("No."),
                                                                        "Derived From Line No." = const(0)));
            Caption = 'Quantity Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity of the items that are already shipped.';
        }
        field(5232662; "BET FN Quantity"; Decimal)
        {

            CalcFormula = sum("Transfer Line".Quantity where("Document No." = field("No."),
                                                              "Derived From Line No." = const(0)));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            MinValue = 0;
            ToolTip = 'Specifies the total quantity of the item.';
        }
        field(5232663; "BET FN Transfer From Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Zone Code';
            TableRelation = Zone.Code where("Location Code" = field("Transfer-from Code"));
        }
        field(5232664; "BET FN Transfer To Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Zone Code';
            TableRelation = Zone.Code where("Location Code" = field("Transfer-to Code"));
        }
        field(5232665; "BET FN Sequence Scan Form"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sequence Scan-Form';
        }
        field(5232666; "BET FN Ignore Transfer Frm Bin"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ignore Transfer From Bin';
        }
        field(5232667; "BET FN General Bus Post Gr"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';

            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
                UpdateTransLines(Rec, FieldNo("BET FN General Bus Post Gr"));
            end;
        }
        field(5232668; "BET FN Return Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Return Reason Code';
            TableRelation = "Return Reason";
            ToolTip = 'Specifies the Return Reason Code.';
        }
        field(5407541; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(5079200; "BET FN Source Type2"; Enum "BET FN Trans Order Source Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
            ToolTip = 'Specifies the Source Type.';
        }
        field(5407542; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
            ToolTip = 'Specifies the value of the Source Subtype field.';
        }
        field(5407543; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            ToolTip = 'Specifies the Source No.';
        }
        field(5407544; "BET FN Post As Sales"; Boolean)
        {
            Caption = 'Buchen als VK';
            DataClassification = CustomerContent;
        }
        field(5079201; "BET FN Scan into Qty. to Ship"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Scan into Qty. to Ship';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteTag = '22.1';
            ObsoleteReason = '#26273 Pending removal - field will be removed in future updates.';
        }
        field(5079202; "BET FN Transfer-from Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-from Company Name';
            Editable = false;
            TableRelation = Company.Name;
            ToolTip = 'Specifies the Transfer-from Company name. Depends on the attached to company field for the transfer-from location';
        }
        field(5079203; "BET FN Transfer-to Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Transfer-to Company Name';
            Editable = false;
            TableRelation = Company.Name;
            ToolTip = 'Specifies the Transfer-to Company name. Depends on the attached to company field for the transfer-to location';
        }
        field(5079204; "BET FN Shipment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            ToolTip = 'Specifies the Shipment No.';
        }
    }

    keys
    {
        key("BET FN Key2"; "Transfer-from Code", "Transfer-to Code", Status)
        {
        }
        key("BET FN Key3"; "BET FN From Rplnsht Doc No")
        {
        }
        key("BET FN Key4"; "BET FN Source Type", "BET FN Source No", "BET FN Source Subtype") { }
    }
}
