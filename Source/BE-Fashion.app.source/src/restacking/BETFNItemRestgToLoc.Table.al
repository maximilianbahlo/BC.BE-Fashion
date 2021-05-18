/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
table 5581073 "BET FN Item Restg To Loc"
{
    Caption = 'Item Restacking Receiving Location';
    DrillDownPageID = "BET FN Item Restg To Loc Sub";
    LookupPageID = "BET FN Item Restg To Loc Sub";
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
                BETFNItemRestgFromLoc_LT: Record "BET FN Item Restg From Loc";
                ReceivingLocation_Err: Label 'A receiving location must not simultaneously be a give away location.';
            begin
                if "Location Code" <> '' then begin
                    if BETFNItemRestgFromLoc_LT.Get("Document No.", "Location Code") then
                        Error(ReceivingLocation_Err);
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
                end else begin
                    Name := '';
                    Address := '';
                    City := '';
                    "Post Code" := '';
                    "Country/Region Code" := '';
                    "Source Company" := '';
                    "Customer Price Group" := '';
                end;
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
        field(17; "Maximum Quantity To Receive"; Decimal)
        {
            BlankZero = true;
            Caption = 'Maximum quantity to receive';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckMinimumMaximumToReceive();
            end;
        }
        field(18; "Quantity To Receive"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("BET FN Item Restg Inbound Qty"."Quantity to Receive" WHERE("Document No." = FIELD("Document No."),
                                                                                         "To Location Code" = FIELD("Location Code")));
            Caption = 'Quantity to receive';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(19; "Minimum Quantity To Receive"; Decimal)
        {
            BlankZero = true;
            Caption = 'Minimum quantity to receive';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckMinimumMaximumToReceive();
            end;
        }
        field(20; "Max. Qty. per Colour To Rec."; Decimal)
        {
            BlankZero = true;
            Caption = 'Maximum Quantity per Colour to receive';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            DataClassification = CustomerContent;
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
        BETFNItemRestgColourToLoc_LT: Record "BET FN Item Restg Colour ToLoc";
        BETFNItemRestgInboundQty_LT: Record "BET FN Item Restg Inbound Qty";
        InboundQtiesCalculated_Qst: Label 'For the receiving location %1 the inbound quantities have been calculated. This would be deleted.', Comment = '%1 = Location';
        CanceledByUser_Err: Label 'Canceled by User.';
    begin
        BETFNItemRestgInboundQty_LT.Reset();
        BETFNItemRestgInboundQty_LT.SetCurrentKey("Document No.", "To Location Code");
        BETFNItemRestgInboundQty_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgInboundQty_LT.SetRange("To Location Code", "Location Code");
        if not BETFNItemRestgInboundQty_LT.IsEmpty then
            if Confirm(InboundQtiesCalculated_Qst, false, "Location Code") then
                BETFNItemRestgInboundQty_LT.DeleteAll()
            else
                Error(CanceledByUser_Err);

        BETFNItemRestgColourToLoc_LT.Reset();
        BETFNItemRestgColourToLoc_LT.SetCurrentKey("Document No.", "Item No.", Colour, "Location Code");
        BETFNItemRestgColourToLoc_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgColourToLoc_LT.SetRange("Location Code", "Location Code");
        if not BETFNItemRestgColourToLoc_LT.IsEmpty then
            BETFNItemRestgColourToLoc_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        BETFNItemRestgToLoc_LT: Record "BET FN Item Restg To Loc";
        BETFNItemRestgItemColour_LT: Record "BET FN Item Restg Item Colour";
        BETFNItemRestgMgt_LC: Codeunit "BET FN Item Restg Mgt";
    begin
        BETFNItemRestgToLoc_LT.Reset();
        BETFNItemRestgToLoc_LT := Rec;
        BETFNItemRestgToLoc_LT.SetRecFilter();

        BETFNItemRestgItemColour_LT.Reset();
        BETFNItemRestgItemColour_LT.SetRange("Document No.", "Document No.");
        BETFNItemRestgMgt_LC.UpdateColourToLocation(BETFNItemRestgToLoc_LT, BETFNItemRestgItemColour_LT, 1);
    end;

    [Scope('OnPrem')]
    procedure CheckMinimumMaximumToReceive()
    var
        Quantity_Err: Label '%1 must be greater than %2.', Comment = '%1 = "Maximum Quantity To Receive", %2 = "Minimum Quantity To Receive"';
    begin
        if "Maximum Quantity To Receive" > 0 then
            if "Maximum Quantity To Receive" < "Minimum Quantity To Receive" then
                Error(Quantity_Err, FieldCaption("Maximum Quantity To Receive"), FieldCaption("Minimum Quantity To Receive"));
    end;
}

