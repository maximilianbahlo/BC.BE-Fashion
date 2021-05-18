/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581072 "BET FN Item Restg From Loc"
{
    Caption = 'Item Restacking Give Away Location';
    DrillDownPageID = "BET FN Item Restg From Loc Sub";
    LookupPageID = "BET FN Item Restg From Loc Sub";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "BET FN Item Restg Header";
            DataClassification = CustomerContent;
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location WHERE("BET FN Shop" = CONST(true),
                                            "Use As In-Transit" = CONST(false));
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Location_LT: Record Location;
                BETFNItemRestgToLoc_LT: Record "BET FN Item Restg To Loc";
                BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
                GiveAwayLocation_Err: Label 'A give away location must not simultaneously be a receiving location.';
            begin
                if "Location Code" <> '' then begin
                    if BETFNItemRestgToLoc_LT.Get("Document No.", "Location Code") then
                        Error(GiveAwayLocation_Err);
                    Location_LT.Get("Location Code");
                    Location_LT.TestField("BET FN Attached to Company");
                    Location_LT.TestField("BET FN Location Price Group");

                    Name := Location_LT.Name;
                    Address := Location_LT.Address;
                    City := Location_LT.City;
                    "Post Code" := Location_LT."Post Code";
                    "Country/Region Code" := Location_LT."Country/Region Code";
                    "Source Company" := Location_LT."BET FN Attached to Company";
                    "Customer Price Group" := Location_LT."BET FN Location Price Group";
                    "Calculation Date" := WorkDate();
                end else begin
                    Name := '';
                    Address := '';
                    City := '';
                    "Post Code" := '';
                    "Country/Region Code" := '';
                    "Source Company" := '';
                    "Customer Price Group" := '';
                    "Calculation Date" := 0D;
                end;

                BETFNItemRestgMgt_LC.CalculateValuesFromLocation(Rec, "Calculation Date");
            end;
        }
        field(10; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
        }
        field(11; Address; Text[100])
        {
            Caption = 'Address';
            DataClassification = CustomerContent;
        }
        field(12; City; Text[30])
        {
            Caption = 'City';
            DataClassification = CustomerContent;
        }
        field(13; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            DataClassification = CustomerContent;
        }
        field(14; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
            DataClassification = CustomerContent;
        }
        field(15; "Source Company"; Text[30])
        {
            Caption = 'Source Company';
            TableRelation = Company.Name;
            DataClassification = CustomerContent;
        }
        field(16; "Customer Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group".Code;
            DataClassification = CustomerContent;
        }
        field(17; "Maximum Qantity To Give Away"; Decimal)
        {
            BlankZero = true;
            Caption = 'Maximum quantity to give away';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(18; "Sales Quantity last 10 Days"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Quantity last 10 Days';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(19; "Sales Quantity last 20 Days"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Quantity last 20 Days';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(20; "Sales Quantity last 30 Days"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Quantity. last 30 Days';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
        }
        field(21; "Sales Margin last 30 Days"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin last 30 Days';
            DecimalPlaces = 0 : 2;
            DataClassification = CustomerContent;
        }
        field(22; "Calculation Date"; Date)
        {
            Caption = 'Calculation Date';
            DataClassification = CustomerContent;
        }
        field(23; "Quantity to Give Away"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("BET FN Item Restg Outbound Qty"."Quantity to Give Away" WHERE("Document No." = FIELD("Document No."),
                                                                                            "Location Code" = FIELD("Location Code"),
                                                                                            "To Ignore" = CONST(false)));
            Caption = 'Quantity to Give Away';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Quantity to Give Away (calc.)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("BET FN Item Restg Outbound Qty"."Quantity to Give Away (calc.)" WHERE("Document No." = FIELD("Document No."),
                                                                                                    "Location Code" = FIELD("Location Code"),
                                                                                                    "To Ignore" = CONST(false)));
            Caption = 'Quantity to Give Away (calculated)';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Location Code")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNItemRestgOutboundQty_LT: Record "BET FN Item Restg Outbound Qty";
        BETFNItemRestgInboundQty_LT: Record "BET FN Item Restg Inbound Qty";
        DeleteOutboundQties_Qst: Label 'For the give away location %1 the outbound quantities have been calculated. This would be deleted.', Comment = '%1 = give away location';
        CanceledByUser_Err: Label 'Canceled by User.';
        DeleteInboundQties_Qst: Label 'For the give away location %1 the inbound quantities for receiving locations have been calculated. This would be deleted.', Comment = '%1 = give away location';
    begin
        BETFNItemRestgOutboundQty_LT.Reset();
        BETFNItemRestgOutboundQty_LT.SetCurrentKey("Document No.", "Location Code");
        BETFNItemRestgOutboundQty_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgOutboundQty_LT.SetRange("Location Code", "Location Code");
        if not BETFNItemRestgOutboundQty_LT.IsEmpty() then
            if Confirm(DeleteOutboundQties_Qst, false, "Location Code") then
                BETFNItemRestgOutboundQty_LT.DeleteAll()
            else
                Error(CanceledByUser_Err);

        BETFNItemRestgInboundQty_LT.Reset();
        BETFNItemRestgInboundQty_LT.SetCurrentKey("Document No.", "From Location Code", "Item No.", Colour);
        BETFNItemRestgInboundQty_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgInboundQty_LT.SetRange("From Location Code", "Location Code");
        if not BETFNItemRestgInboundQty_LT.IsEmpty() then
            if Confirm(DeleteInboundQties_Qst, false, "Location Code") then
                BETFNItemRestgInboundQty_LT.DeleteAll()
            else
                Error(CanceledByUser_Err);
    end;
}

