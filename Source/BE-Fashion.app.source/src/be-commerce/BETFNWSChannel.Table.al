/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407543 "BET FN WS Channel"
{
    // [be-commerce]
    // BEDAV SF 17.04.15 new field 29..30
    // BEDAV SF 27.04.15 new fields 31..32
    // BEDAV SF 16.02.16 notficiation
    // BEDAV SF 16.02.16 new field 34
    // BEDAV SF 19.02.16 new field 35
    // BEDAV SF 01.03.16 new field 36

    Caption = 'Webshop Channel';
    DrillDownPageID = "BET FN WS Channels";
    LookupPageID = "BET FN WS Channels";

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "No. of ass. Attachment Types"; Integer)
        {

            CalcFormula = Count("BET FN WS Properties Assigned" WHERE("Source Type" = CONST(5407543),
                                                                     "Source Code 1" = FIELD(Code),
                                                                     "Destination Type" = CONST(5138719)));
            Caption = 'No. of ass. Attachment Types';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "No. of ass. Languages"; Integer)
        {

            CalcFormula = Count("BET FN WS Properties Assigned" WHERE("Source Type" = CONST(5407543),
                                                                     "Source Code 1" = FIELD(Code),
                                                                     "Destination Type" = CONST(8)));
            Caption = 'No. of assigned Languages';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Location Group Webshop"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Group Inventory Sale';
            TableRelation = "BET FN Location Group";
        }
        field(14; "Order Type Webshop"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type Webshop';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(15; "Sales Location Code Webshop"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Location Code Webshop';
            TableRelation = Location;
        }
        field(16; "Allow Contact Modification"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Contact Modification';
        }
        field(17; "No. of ass. Country PostGroups"; Integer)
        {

            CalcFormula = Count("BET FN WS Properties Assigned" WHERE("Source Type" = CONST(5407543),
                                                                     "Source Code 1" = FIELD(Code),
                                                                     "Destination Type" = CONST(9)));
            Caption = 'No. of ass. Country PostGroups';
            Editable = false;
            FieldClass = FlowField;

            trigger OnLookup()
            var
                WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
                WebshopCountryDefPostInf_LP: Page "BET FN WS Country Setup";
            begin
                Clear(WebshopCountryDefPostInf_LP);
                Clear(WebshopPropertiesAssigned_LT);
                WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
                WebshopPropertiesAssigned_LT.SetRange("Source Code 1", Code);
                WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Country/Region");
                WebshopCountryDefPostInf_LP.SetTableView(WebshopPropertiesAssigned_LT);
                WebshopCountryDefPostInf_LP.RunModal();
            end;
        }
        field(19; "Loc. Group Branch Inventory"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Loc. Group Branch Inventory';
            TableRelation = "BET FN Location Group";
        }
        field(20; "No. of ass. Webshop Line Types"; Integer)
        {

            CalcFormula = Count("BET FN WS Properties Assigned" WHERE("Source Type" = CONST(5407543),
                                                                     "Source Code 1" = FIELD(Code),
                                                                     "Destination Type" = CONST(5407559)));
            Caption = 'No. of ass. Webshop Line Types';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Use Internal Editor"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Internal Editor';
            Description = 'BEDAV [be-commerce] ROP 09.02.15';
        }
        field(22; "Confirm Ext.Type Conversion"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Confirm Ext.Type Conversion';
            Description = 'BEDAV [be-commerce] ROP 10.02.15';
        }
        field(23; "Release Document"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Release Document';
        }
        field(24; "Release Warehouse Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Release Warehouse Shipment';
        }
        field(25; "Check Availability On Import"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check Availability On Import';
        }
        field(26; "Use Origin Document No."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Origin Document No.';
        }
        field(27; "Allocate Orders"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allocate Orders';
        }
        field(28; "Error Notification Order/Cont."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Notification Order/Cont.';
            TableRelation = "BET FN Notification Use Setup".Code WHERE("Type of Use" = CONST(Webshop));
        }
        field(29; "Check Start With Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Start With Document No.';
            Description = 'BEDAV SF 17.04.15';
        }
        field(30; "Doc.Date Retroactive to read"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Doc.Date Retroactive to read';
            Description = 'BEDAV SF 17.04.15';
        }
        field(31; "Import deactivate"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Import deactivate';
            Description = 'BEDAV SF 27.04.15';
        }
        field(32; "Export deactivate"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export deactivate';
            Description = 'BEDAV SF 27.04.15';
        }
        field(34; "Start Small Check Lines"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Small Check Lines';
            Description = 'BEDAV SF 16.02.16';
        }
        field(35; "Per Order one Whs.Shipment"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Per Order one Whs.Shipment';
            Description = 'BEDAV SF 19.02.16';
        }
        field(36; "Freight Cost From Shop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Cost From Shop';
            Description = 'BEDAV SF 01.03.16';
        }
        field(37; "Customer Templ. Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Templ. Code';
            TableRelation = "Customer Templ.".Code WHERE("Contact Type" = CONST("BET FN BE-Commerce"));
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

    trigger OnInsert()
    begin
        TestField(Code);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

