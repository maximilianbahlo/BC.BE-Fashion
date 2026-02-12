/// <summary>
/// [restacking]
/// </summary>
table 5594118 "BET FN Restacking To-Loc."
{
    Caption = 'Restacking To-Location';
    DrillDownPageId = "BET FN Restacking To-Locations";
    LookupPageId = "BET FN Restacking To-Locations";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Restacking Col. To-Loc." = rd,
                      tabledata "BET FN Restacking Header" = rm,
                      tabledata "BET FN Restacking Inbound" = r,
                      tabledata "BET FN Restacking Item Colour" = r,
                      tabledata "BET FN Restacking To-Loc." = r,
                      tabledata "Location" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "BET FN Restacking Header";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Document No..';
        }
        field(2; "To-Location Code"; Code[10])
        {
            Caption = 'To-Location Code';
            NotBlank = true;
            TableRelation = Location.Code where("BET FN Attached To Company" = filter(<> ''));
            ToolTip = 'Specifies the To-Location Code.';
            trigger OnValidate()
            var
                Location_LT: Record Location;
            begin
                if "To-Location Code" <> '' then begin
                    Location_LT.Get("To-Location Code");
                    Location_LT.TestField("BET FN Attached To Company");

                    case Location_LT."BET FN Type" of
                        Location_LT."BET FN Type"::Retail:
                            begin
                                Location_LT.TestField("BET FN Location Price Group");
                                "Customer Price Group" := Location_LT."BET FN Location Price Group";
                            end;
                    // Location_LT."BET FN Type"::"Whole Sale":
                    //     begin
                    //         /*
                    //         Location_LT.TestField("Sales Price Group Purch. Order");
                    //         "Customer Price Group" := Location_LT."Sales Price Group Purch. Order";
                    //         */
                    //     end;
                    end;
                    Name := Location_LT.Name;
                    Address := Location_LT.Address;
                    City := Location_LT.City;
                end else begin
                    "Customer Price Group" := '';
                    Name := '';
                    Address := '';
                    City := '';
                end;
            end;
        }
        field(10; Name; Text[100])
        {
            Caption = 'Name';
            ToolTip = 'Specifies the Name.';
        }
        field(11; Address; Text[100])
        {
            Caption = 'Address';
            ToolTip = 'Specifies the Address.';
        }
        field(12; City; Text[100])
        {
            Caption = 'City';
            ToolTip = 'Specifies the City.';
        }
        field(209; "Customer Price Group"; Code[10])
        {
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group".Code;
            ToolTip = 'Specifies the Customer Price Group.';
        }
        field(300; "Attached to Company"; Text[30])
        {
            CalcFormula = lookup(Location."BET FN Attached To Company" where(Code = field("To-Location Code")));
            Caption = 'Attached to Company';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Company.Name;
            ToolTip = 'Specifies the Attached to Company.';
        }
        field(301; "Max. inbound Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. inbound Qty.';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Max. inbound Qty..';
            trigger OnValidate()
            begin
                CheckMinMax();
            end;
        }
        field(302; "Max. Qty. per Colour"; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. Qty. per Colour';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Max. Qty. per Colour.';
        }
        field(303; "Min. inbound Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Min. inbound Qty.';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Min. inbound Qty..';
            trigger OnValidate()
            begin
                CheckMinMax();
            end;
        }
        field(304; "Inbound Qty."; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Restacking Inbound".Quantity where("Document No." = field("Document No."),
                                                                          "To-Location Code" = field("To-Location Code"),
                                                                          "Variant Code" = const('')));
            Caption = 'Inbound Qty.';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Inbound Qty..';
        }
    }

    keys
    {
        key(Key1; "Document No.", "To-Location Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        RestackingColourToLocation_LT: Record "BET FN Restacking Col. To-Loc.";
        RestackingInboundQuantity_LT: Record "BET FN Restacking Inbound";
    begin
        if "To-Location Code" <> '' then begin
            RestackingInboundQuantity_LT.SetRange("Document No.", "Document No.");
            RestackingInboundQuantity_LT.SetRange("To-Location Code", "To-Location Code");
            if not RestackingInboundQuantity_LT.IsEmpty() then
                Error(InboundLocationCanNotBeDeleted_Err, "To-Location Code");

            RestackingColourToLocation_LT.SetCurrentKey("To-Location Code");
            RestackingColourToLocation_LT.SetRange("Document No.", "Document No.");
            RestackingColourToLocation_LT.SetRange("To-Location Code", "To-Location Code");
            if not RestackingColourToLocation_LT.IsEmpty() then
                RestackingColourToLocation_LT.DeleteAll();
        end;
    end;

    trigger OnInsert()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RestackingHeader_LT: Record "BET FN Restacking Header";
        RestItemColour_LT: Record "BET FN Restacking Item Colour";
        RestToLoc_LT: Record "BET FN Restacking To-Loc.";
        RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
    begin
        TestField("Document No.");
        TestField("To-Location Code");
        RestToLoc_LT := Rec;
        RestToLoc_LT.SetRecFilter();
        RestItemColour_LT.SetRange("Document No.", "Document No.");
        RestackingMgt_LC.UpdateColourToLocation(RestToLoc_LT, RestItemColour_LT, false, true);

        if "Max. inbound Qty." = 0 then begin
            FashionSetup_LT.Get();
            "Max. inbound Qty." := FashionSetup_LT."Rest. default Max. Qty. To-Loc";
        end;

        RestackingHeader_LT.Get("Document No.");
        if RestackingHeader_LT.Status = RestackingHeader_LT.Status::Open then
            if RestackingMgt_LC.SetStatus(RestackingHeader_LT) then
                RestackingHeader_LT.Modify();
    end;

    trigger OnRename()
    begin
        Error(RenameNotAllowed_Err);
    end;

    var
        InboundLocationCanNotBeDeleted_Err: Label 'The inbound location %1 can not be deleted because there are already transfer quantities.', Comment = '%1 = Rec."To-Location Code"';
        RenameNotAllowed_Err: Label 'Rename ist not allowed.';

    procedure CheckStatus(RestackingLocation_PT: Record "BET FN Restacking To-Loc.")
    var
        RestackingHeader_LT: Record "BET FN Restacking Header";
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
    begin
        RestackingHeader_LT.Get(RestackingLocation_PT."Document No.");
        if not (RestackingHeader_LT.Status in [RestackingHeader_LT.Status::Open, RestackingHeader_LT.Status::Prepared])
        then
            Error(StatusNotOpenOrPrepared_Err);
    end;

    procedure SetStatusPrepared(RestackingLocation_PT: Record "BET FN Restacking To-Loc.")
    var
        RestackingHeader_LT: Record "BET FN Restacking Header";
    begin
        RestackingHeader_LT.Get(RestackingLocation_PT."Document No.");
        if RestackingHeader_LT.Status = RestackingHeader_LT.Status::Open then begin
            RestackingHeader_LT.Validate(Status, RestackingHeader_LT.Status::Prepared);
            RestackingHeader_LT.Modify();
        end;
    end;

    procedure CheckMinMax()
    var
        MustBeGreater_Err: Label '%1 must be greater than %2.', Comment = '%1 = Rec.FieldCaption("Max. inbound Qty."); %2 =  FieldCaption("Min. inbound Qty.")';
    begin
        if "Max. inbound Qty." > 0 then
            if "Max. inbound Qty." < "Min. inbound Qty." then
                Error(MustBeGreater_Err, FieldCaption("Max. inbound Qty."), FieldCaption("Min. inbound Qty."));
    end;
}

