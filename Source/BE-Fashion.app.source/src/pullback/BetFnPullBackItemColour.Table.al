/// <summary>
/// [pullback]
/// </summary>
table 5594101 "BET FN Pull Back Item Colour"
{
    Caption = 'Pull Back Item Colour';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = CustomerContent;
            TableRelation = "BET FN Pull Back Header";
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if "Item No." <> '' then begin
                    Item_LT.Get("Item No.");
                    "Item No. 2" := Item_LT."No. 2";
                end else
                    "Item No. 2" := '';
            end;
        }
        field(3; "Colour Code"; Code[35])
        {
            Caption = 'Colour Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(10; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            DataClassification = CustomerContent;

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
        }
        field(12; "Colour Text"; Text[50])
        {
            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("Colour Code")));
            Caption = 'Colour Text';
            Editable = false;
            FieldClass = FlowField;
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
        StatusNotOpenOrPrepared_Err: Label 'Status not open or prepared!';
        InsertFields_Err: Label 'Please insert one of the fields: %1, %2!', Comment = '%1 = PullBackHeader_PT.FieldCaption("Pull Back to Location"); %2 =PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc.")';
    begin
        if not (PullBackHeader_PT.Status in [PullBackHeader_PT.Status::Open, PullBackHeader_PT.Status::Prepared, PullBackHeader_PT.Status::"SKU per Location calculated"]) then
            Error(StatusNotOpenOrPrepared_Err);

        PullBackHeader_PT.TestField(Startdate);
        PullBackHeader_PT.TestField(Enddate);

        if (PullBackHeader_PT."Pull Back to Location" = '') and not PullBackHeader_PT."Pull Back to all. Block. Loc." then
            Error(InsertFields_Err, PullBackHeader_PT.FieldCaption("Pull Back to Location"),
                                            PullBackHeader_PT.FieldCaption("Pull Back to all. Block. Loc."));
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

