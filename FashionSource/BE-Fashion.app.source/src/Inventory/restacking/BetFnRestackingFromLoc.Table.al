/// <summary>
/// [restacking]
/// </summary>
table 5594113 "BET FN Restacking From-Loc."
{
    Caption = 'Restacking From-Location';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Restacking Header" = rm,
                      tabledata "BET FN Restacking Outbound" = r,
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
        }
        field(2; "From-Location Code"; Code[10])
        {
            Caption = 'From-Location Code';
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the From-Location Code.';
            trigger OnValidate()
            var
                RestackingToLocation_LT: Record "BET FN Restacking To-Loc.";
                Location_LT: Record Location;
                RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
            begin
                if "From-Location Code" <> '' then begin
                    if RestackingToLocation_LT.Get("Document No.", "From-Location Code") then
                        Error(InboundLocation_Err);

                    Location_LT.Get("From-Location Code");
                    Location_LT.TestField("BET FN Attached To Company");
                    case Location_LT."BET FN Type" of
                        Location_LT."BET FN Type"::Retail:
                            begin
                                Location_LT.TestField("BET FN Location Price Group");
                                "Customer Price Group" := Location_LT."BET FN Location Price Group";
                            end;
                    // Location_LT."BET FN Type"::"Whole Sale":
                    //     begin
                    //     end;
                    end;

                    Name := Location_LT.Name;
                    Address := Location_LT.Address;
                    City := Location_LT.City;
                    "Calculation Date" := WorkDate();
                end else begin
                    "Customer Price Group" := '';
                    Name := '';
                    Address := '';
                    City := '';
                    "Calculation Date" := 0D;
                end;

                RestackingMgt_LC.CalcValues_FromLoc(Rec, "Calculation Date");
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
        field(12; City; Text[30])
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
            CalcFormula = lookup(Location."BET FN Attached To Company" where(Code = field("From-Location Code")));
            Caption = 'Attached to Company';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Company.Name;
            ToolTip = 'Specifies the Attached to Company.';
        }
        field(301; "Max. outbound Qty."; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. outbound Qty.';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Max. outbound Qty..';
        }
        field(302; "Sales Qty. last 10 Days"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Qty. last 10 Days';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Sales Qty. last 10 Days.';
        }
        field(303; "Sales Qty. last 20 Days"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Qty. last 20 Days';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Sales Qty. last 20 Days.';
        }
        field(304; "Sales Qty. last 30 Days"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Qty. last 30 Days';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the Sales Qty. last 30 Days.';
        }
        field(305; "Sales Margin last 30 Days"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sales Margin last 30 Days';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Sales Margin last 30 Days.';
        }
        field(306; "Outbound Qty."; Decimal)
        {
            BlankZero = true;
            CalcFormula = sum("BET FN Restacking Outbound"."Qty. to distribute" where("Document No." = field("Document No."),
                                                                                       "From-Location Code" = field("From-Location Code"),
                                                                                       "To Ignore" = const(false)));
            Caption = 'Outbound Qty.';
            DecimalPlaces = 0 : 2;
            FieldClass = FlowField;
            Editable = false;
            ToolTip = 'Specifies the Outbound Qty..';
        }
        field(307; "Outbound Qty. (calc.)"; Decimal)
        {
            Editable = false;
            BlankZero = true;
            CalcFormula = sum("BET FN Restacking Outbound"."Outbound Qty. (calc.)" where("Document No." = field("Document No."),
                "From-Location Code" = field("From-Location Code"),
                "To Ignore" = const(false)));
            Caption = 'Outbound Qty. (calc.)';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Outbound Qty. (calc.).';
            FieldClass = FlowField;
        }
        field(308; "Calculation Date"; Date)
        {
            Caption = 'Calculation Date';
        }
    }

    keys
    {
        key(Key1; "Document No.", "From-Location Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        RestackingOutboundQuantity_LT: Record "BET FN Restacking Outbound";
    begin
        if "From-Location Code" <> '' then begin
            RestackingOutboundQuantity_LT.SetRange("Document No.", "Document No.");
            RestackingOutboundQuantity_LT.SetRange("From-Location Code", "From-Location Code");
            if not RestackingOutboundQuantity_LT.IsEmpty() then
                Error(OutBoundLocation_Err, "From-Location Code");
        end;
    end;

    trigger OnInsert()
    var
        RestackingHeader_LT: Record "BET FN Restacking Header";
        RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
    begin
        TestField("Document No.");
        TestField("From-Location Code");

        RestackingHeader_LT.Get("Document No.");
        if RestackingHeader_LT.Status = RestackingHeader_LT.Status::Open then
            if RestackingMgt_LC.SetStatus(RestackingHeader_LT) then
                RestackingHeader_LT.Modify();
    end;

    var
        InboundLocation_Err: Label 'A inbound location must not simultaneously be a outbound location.';
        OutBoundLocation_Err: Label 'The outbound location %1 can not be deleted because the outbound quantities have been calculated.', Comment = '%1 = Rec."From-Location Code"';

    procedure CheckStatus(RestackingLocation_PT: Record "BET FN Restacking From-Loc.")
    var
        RestackingHeader_LT: Record "BET FN Restacking Header";
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
    begin
        RestackingHeader_LT.Get(RestackingLocation_PT."Document No.");
        if not (RestackingHeader_LT.Status in [RestackingHeader_LT.Status::Open, RestackingHeader_LT.Status::Prepared]) then
            Error(StatusNotOpenOrPrepared_Err);
    end;

    procedure SetStatusPrepared(RestackingLocation_PT: Record "BET FN Restacking From-Loc.")
    var
        RestackingHeader_LT: Record "BET FN Restacking Header";
    begin
        RestackingHeader_LT.Get(RestackingLocation_PT."Document No.");
        if RestackingHeader_LT.Status = RestackingHeader_LT.Status::Open then begin
            RestackingHeader_LT.Validate(Status, RestackingHeader_LT.Status::Prepared);
            RestackingHeader_LT.Modify();
        end;
    end;
}

