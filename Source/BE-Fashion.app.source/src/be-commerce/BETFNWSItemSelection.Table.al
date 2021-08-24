/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407555 "BET FN WS Item Selection"
{
    // [be-commerce]
    // BEDAV SF 18.05.15 Anp. Freigabe zurücksetzen
    // BEDAV USC 20.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 22.03.16 new key Item No.,Variant Code,Webshop Channel Code

    Caption = 'Webshop Item Selection';

    fields
    {
        field(1; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            TableRelation = "BET FN WS Channel".Code;
        }
        field(2; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(3; "Source Code 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 1';
            Editable = false;
            TableRelation = Item."No.";
        }
        field(4; "Source Code 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 2';
            Editable = false;
        }
        field(5; "Source Code 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 3';
            Editable = false;
        }
        field(10; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
        }
        field(11; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Editable = false;
        }
        field(12; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(13; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(14; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 20.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(15; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'BEDAV USC 20.10.15 Text30 => Text50';
            Editable = false;
        }
        field(16; "Variant Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Variant Code';
            Editable = false;
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(20; "Webshop Item"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Item';

            trigger OnValidate()
            begin
                UpdateItemSelectionLines(Rec, FieldCaption("Webshop Item"));
            end;
        }
        field(21; Released; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Released';
        }
        field(22; "Release as from date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Release as from date';

            trigger OnValidate()
            begin
                UpdateItemSelectionLines(Rec, FieldCaption("Release as from date"));
            end;
        }
        field(23; "First Released Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Released Date';
        }
        field(24; "Manually Reset Released"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manually Reset Released';

            trigger OnValidate()
            begin
                if "Manually Reset Released" then begin
                    "Manually Reset Released at" := WorkDate();
                    "Manually Reset Released by" := UserId();
                    if Released then
                        Released := false;

                end else begin
                    "Manually Reset Released at" := 0D;
                    "Manually Reset Released by" := '';
                end;

                UpdateItemSelectionLines(Rec, FieldCaption("Manually Reset Released"));
            end;
        }
        field(25; "Manually Reset Released by"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Manually Reset Released by';
        }
        field(26; "Manually Reset Released at"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Manually Reset Released at';
        }
        field(27; "Item No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';

            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
                if "Item No." <> '' then
                    Item_LT.Get("Item No.");
                if Page.RunModal(0, Item_LT) = Action::LookupOK then
                    Validate("Item No. 2", Item_LT."No. 2");
            end;

            trigger OnValidate()
            var
                Item_LT: Record Item;
                NoIsNotUniqueErr: Label 'No. 2 is not unique.';
            begin
                if "Item No. 2" <> '' then begin
                    Item_LT.Reset();
                    Item_LT.SetCurrentKey("No. 2");
                    Item_LT.SetRange("No. 2", "Item No. 2");
                    if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                        Validate("Item No.", Item_LT."No.")
                    else
                        Error(NoIsNotUniqueErr);
                end;
            end;
        }
        field(100; Indentation; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Indentation';
            MinValue = 0;
        }
        field(101; Sorting; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sort';
        }
        field(1000; "Sent to Webshop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sent to Webshop';
        }
        field(1001; "Changed for Webshop at"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Changed for Webshop at';
        }
        field(1002; "Inventory Sent to Webshop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Sent to Webshop';
        }
        field(1003; "Last Stock Change at"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Stock Change at';
        }
        field(1004; "Sales Prices Sent to Webshop"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Prices Sent to Webshop';
        }
        field(1005; "Last Sales Price Change at"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Sales Price Change at';
        }
    }

    keys
    {
        key(Key1; "Webshop Channel Code", "Source Type", "Source Code 1", "Source Code 2", "Source Code 3")
        {
            Clustered = true;
        }
        key(Key2; "Webshop Channel Code", "Source Code 1", Sorting)
        {
        }
        key(Key3; "Webshop Item", "Sent to Webshop", "Changed for Webshop at")
        {
            MaintainSIFTIndex = false;
        }
        key(Key4; "Webshop Item", "Inventory Sent to Webshop", "Last Stock Change at")
        {
            MaintainSIFTIndex = false;
        }
        key(Key5; "Webshop Item", "Sales Prices Sent to Webshop", "Last Sales Price Change at")
        {
        }
        key(Key6; "Item No.", "Variant Code", "Webshop Channel Code")
        {
        }
    }

    fieldgroups
    {
    }

    procedure UpdateItemSelectionLines(WebshopItemSelection_PT: Record "BET FN WS Item Selection"; ChangedFieldName_P: Text[100])
    var
        WebshopSetup_LT: Record "BET FN WS Setup";
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        Modifyall_L: Boolean;
        FieldNotDefinedErr: Label 'Field %1 not defined.', Comment = '%1: fieldname';
    begin
        WebshopSetup_LT.Get();
        Clear(Modifyall_L);
        // Prüfung das Änderungsquelle auch mit dem in der Einrichtung übereinstimmt!
        case WebshopItemSelection_PT."Source Type" of
            27:
                begin
                    WebshopSetup_LT.TestField("Level Item Webshop Release", WebshopSetup_LT."Level Item Webshop Release"::Item);

                    WebshopItemSelection_LT.Reset();
                    WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopItemSelection_PT."Webshop Channel Code");
                    WebshopItemSelection_LT.SetRange("Source Code 1", WebshopItemSelection_PT."Source Code 1");
                    WebshopItemSelection_LT.SetFilter("Source Type", '%1|%2', Database::"BET FN Colours Assigned", Database::"Item Variant");  // Update Farbe und Variante

                    Modifyall_L := not WebshopItemSelection_LT.IsEmpty();
                end;

            5079216:
                begin
                    WebshopSetup_LT.TestField("Level Item Webshop Release", WebshopSetup_LT."Level Item Webshop Release"::Colour);

                    WebshopItemSelection_LT.Reset();
                    WebshopItemSelection_LT.SetRange("Webshop Channel Code", WebshopItemSelection_PT."Webshop Channel Code");
                    WebshopItemSelection_LT.SetRange("Source Code 1", WebshopItemSelection_PT."Source Code 1");
                    WebshopItemSelection_LT.SetFilter("Source Type", '%1', Database::"Item Variant");  // Update auf Variante
                    WebshopItemSelection_LT.SetRange(Colour, WebshopItemSelection_PT."Source Code 2");

                    Modifyall_L := not WebshopItemSelection_LT.IsEmpty();
                end;

            5401:
                begin
                    WebshopSetup_LT.TestField("Level Item Webshop Release", WebshopSetup_LT."Level Item Webshop Release"::"Item Variant");
                    // keine Vererbung nach unten!
                    Modifyall_L := false;
                end;
        end;

        // Feld Update
        if Modifyall_L then
            case ChangedFieldName_P of
                WebshopItemSelection_PT.FieldCaption(WebshopItemSelection_PT."Webshop Item"):
                    WebshopItemSelection_LT.ModifyAll("Webshop Item", WebshopItemSelection_PT."Webshop Item");

                WebshopItemSelection_PT.FieldCaption(WebshopItemSelection_PT."Release as from date"):
                    WebshopItemSelection_LT.ModifyAll("Release as from date", WebshopItemSelection_PT."Release as from date");

                WebshopItemSelection_PT.FieldCaption(WebshopItemSelection_PT."Manually Reset Released"):
                    begin
                        WebshopItemSelection_LT.ModifyAll("Manually Reset Released", WebshopItemSelection_PT."Manually Reset Released");
                        WebshopItemSelection_LT.ModifyAll("Manually Reset Released by", WebshopItemSelection_PT."Manually Reset Released by");
                        WebshopItemSelection_LT.ModifyAll("Manually Reset Released at", WebshopItemSelection_PT."Manually Reset Released at");
                        //BEDAV SF 18.05.15... auf allen Ebenen setzen, true wird dann durch Freigabe Prozess gesteuert
                        if WebshopItemSelection_PT."Manually Reset Released" then
                            WebshopItemSelection_LT.ModifyAll(Released, false);
                        //...BEDAV SF 18.05.15
                    end;

                else
                    Error(FieldNotDefinedErr, ChangedFieldName_P);
            end;
    end;
}

