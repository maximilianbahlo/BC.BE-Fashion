/// <summary>
/// [pullback]
/// </summary>
table 5594102 "BET FN Pull Back From Location"
{
    Caption = 'Pull Back From Location';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Pull Back Header" = rm,
                      tabledata "Location" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Pull Back Header";
        }
        field(2; "From Location Code"; Code[10])
        {
            Caption = 'From Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the From Location Code.';
            trigger OnValidate()
            var
                Location_LT: Record Location;
            begin
                if Location_LT.Get("From Location Code") then begin
                    Name := Location_LT.Name;
                    if Name = '' then
                        Name := Location_LT."BET FN Description";
                    Address := Location_LT.Address;
                    City := Location_LT.City;
                end else begin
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
        field(12; City; Text[30])
        {
            Caption = 'City';
            ToolTip = 'Specifies the City.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "From Location Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        CheckStatus(Rec);
    end;

    trigger OnInsert()
    begin
        TestField("From Location Code");

        CheckStatus(Rec);
        SetStatusPrepared(Rec);
    end;

    trigger OnModify()
    begin
        CheckStatus(Rec);
        SetStatusPrepared(Rec);
    end;

    procedure CheckStatus(PullBackFromLocation_PT: Record "BET FN Pull Back From Location")
    var
        PullBackHeader_LT: Record "BET FN Pull Back Header";
        Vendor: Record Vendor;
        InsertFields_Err: Label 'Please insert one of the fields: %1, %2!', Comment = '%1 = PullBackHeader_LT.FieldCaption("Pull Back to Location"), %2 = PullBackHeader_LT.FieldCaption("Pull Back to all. Block. Loc.")';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        VendorBlocked_Err: Label 'Vendor %1 is blocked for all actions.', Comment = '%1 = Vendor No.';
    begin
        PullBackHeader_LT.Get(PullBackFromLocation_PT."Document No.");
        if not (PullBackHeader_LT.Status in [PullBackHeader_LT.Status::Open, PullBackHeader_LT.Status::Prepared, PullBackHeader_LT.Status::"SKU per Location calculated"])
        then
            Error(StatusNotOpenOrPrepared_Err);

        PullBackHeader_LT.TestField(Startdate);
        PullBackHeader_LT.TestField(Enddate);

        case PullBackHeader_LT."Document Type" of
            PullBackHeader_LT."Document Type"::"Pull back-to Location":

                if (PullBackHeader_LT."Pull Back to Location" = '') and not PullBackHeader_LT."Pull Back to all. Block. Loc." then
                    Error(InsertFields_Err, PullBackHeader_LT.FieldCaption("Pull Back to Location"),
                                                    PullBackHeader_LT.FieldCaption("Pull Back to all. Block. Loc."));
            PullBackHeader_LT."Document Type"::"Pull back-to Vendor":
                begin
                    PullBackHeader_LT.TestField("Pullback to Vendor No.");
                    Vendor.Get(PullBackHeader_LT."Pullback to Vendor No.");
                    if Vendor.Blocked = Vendor.Blocked::All then
                        Error(VendorBlocked_Err, Vendor."No.");
                end;
        end;
    end;

    procedure SetStatusPrepared(PullBackFromLocation_PT: Record "BET FN Pull Back From Location")
    var
        PullBackHeader_LT: Record "BET FN Pull Back Header";
    begin
        PullBackHeader_LT.Get(PullBackFromLocation_PT."Document No.");
        if PullBackHeader_LT.Status = PullBackHeader_LT.Status::Open then begin
            PullBackHeader_LT.Validate(Status, PullBackHeader_LT.Status::Prepared);
            PullBackHeader_LT.Modify();
        end;
    end;
}

