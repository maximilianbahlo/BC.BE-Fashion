/// <summary>
/// [pullback]
/// </summary>
table 5594101 "BET FN Pull Back Item Colour"
{
    Caption = 'Pull Back Item Colour';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Pull Back Header" = rm,
                      tabledata "Item" = r,
                      tabledata "Vendor" = r;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Pull Back Header";
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No..';
            trigger OnValidate()
            var
                PullBackHeader: Record "BET FN Pull Back Header";
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";

                    "Vendor No." := Item_LT."Vendor No.";
                    "Vendor Item No." := Item_LT."Vendor Item No.";
                    PullBackHeader.Get("Document No.");
                    if PullBackHeader."Document Type" = PullBackHeader."Document Type"::"Pull back-to Vendor" then begin
                        PullBackHeader.TestField("Pullback to Vendor No.");
                        TestField("Vendor No.", PullBackHeader."Pullback to Vendor No.");
                    end;
                end else begin
                    "Item No. 2" := '';
                    "Vendor Item No." := '';
                end;
            end;
        }
        field(3; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            NotBlank = true;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Code.';
        }
        field(10; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");

                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoNotUnique_Err: Label 'No. 2 is not unique!';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoNotUnique_Err);
                end;
            end;
        }
        field(11; "Item Description"; Text[100])
        {
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(12; "Colour Text"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Text.';
        }
        field(110; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ValidateTableRelation = true;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(111; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(120; "Vendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
            trigger OnValidate()
            var
                Item: Record Item;
                VendorItemNoNotUnique_Err: Label 'Vendor Item No. is not unique!';
            begin
                if "Vendor Item No." <> '' then begin
                    Item.Reset();
                    Item.SetCurrentKey("Vendor Item No.");
                    Item.SetRange(Item."Vendor Item No.", "Vendor Item No.");
                    if Item.Find('-') and (Item.Next() = 0) then
                        Validate("Item No.", Item."No.")
                    else
                        Error(VendorItemNoNotUnique_Err);
                end;
            end;

            trigger OnLookup()
            var
                PullBackHeader: Record "BET FN Pull Back Header";
                Item: Record Item;
            begin
                if "Item No." <> '' then
                    Item.Get("Item No.")
                else
                    if PullBackHeader.Get("Document No.") then
                        Item.SetFilter("Vendor No.", PullBackHeader."Pullback to Vendor No.");

                if Page.RunModal(0, Item) = Action::LookupOK then
                    Validate("Item No.", Item."No.");
            end;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Item No.", "Colour Code")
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
        TestField("Item No.");

        CheckStatus(Rec);
        SetStatusPrepared(Rec);
    end;

    trigger OnModify()
    begin
        CheckStatus(Rec);
        SetStatusPrepared(Rec);
    end;

    procedure CheckStatus(PullBackItemColour_PT: Record "BET FN Pull Back Item Colour")
    var
        PullBackHeader_LT: Record "BET FN Pull Back Header";
    begin
        PullBackHeader_LT.Get(PullBackItemColour_PT."Document No.");
        CheckHeaderStatus(PullBackHeader_LT);
    end;

    procedure CheckHeaderStatus(PullBackHeader_PT: Record "BET FN Pull Back Header")
    var
        Vendor: Record Vendor;
        InsertFields_Err: Label 'Please insert one of the fields: %1, %2!', Comment = '%1 = PullBackHeader_PT.FieldCaption("Pull Back to Location"); %2 =PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc.")';
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        VendorBlocked_Err: Label 'Vendor %1 is blocked for all actions.', Comment = '%1 = Vendor No.';
    begin
        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Open, PullBackHeader_PT.Status::Prepared, PullBackHeader_PT.Status::"SKU per Location calculated"]) then
            Error(StatusNotOpenOrPrepared_Err);

        PullBackHeader_PT.TestField(Startdate);
        PullBackHeader_PT.TestField(Enddate);

        case PullBackHeader_PT."Document Type" of
            PullBackHeader_PT."Document Type"::"Pull back-to Location":

                if (PullBackHeader_PT."Pull Back to Location" = '') and not PullBackHeader_PT."Pull Back to all. Block. Loc." then
                    Error(InsertFields_Err, PullBackHeader_PT.FieldCaption("Pull Back to Location"),
                                                    PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc."));
            PullBackHeader_PT."Document Type"::"Pull back-to Vendor":
                begin
                    PullBackHeader_PT.TestField("Pullback to Vendor No.");
                    Vendor.Get(PullBackHeader_PT."Pullback to Vendor No.");
                    if Vendor.Blocked = Vendor.Blocked::All then
                        Error(VendorBlocked_Err, Vendor."No.");
                end;
        end;
    end;

    procedure SetStatusPrepared(PullBackItemColour_PT: Record "BET FN Pull Back Item Colour")
    var
        PullBackHeader_LT: Record "BET FN Pull Back Header";
    begin
        PullBackHeader_LT.Get(PullBackItemColour_PT."Document No.");
        if PullBackHeader_LT.Status = PullBackHeader_LT.Status::Open then begin
            PullBackHeader_LT.Validate(Status, PullBackHeader_LT.Status::Prepared);
            PullBackHeader_LT.Modify();
        end;
    end;
}

