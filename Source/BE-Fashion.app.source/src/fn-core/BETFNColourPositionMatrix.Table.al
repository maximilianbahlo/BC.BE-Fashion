/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138672 "BET FN Colour Position Matrix"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Colour Position Matrix';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                ColAssi_LT: Record "BET FN Colours Assigned";
            begin
                if ("Line Type" = "Line Type"::Colour) and (Colour <> '') then begin
                    if ColAssi_LT.Get("Item No.", Colour) then begin
                        Text := ColAssi_LT."Colour Description";
                    end else begin
                        ColAssi_LT.Init();
                        ColAssi_LT."Item No." := "Item No.";
                        ColAssi_LT."Colour Code" := Colour;
                        ColAssi_LT."Colour Description" := Text;
                        ColAssi_LT.Insert();
                    end;
                end;
            end;
        }
        field(3; Text; Text[120])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(4; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            OptionCaption = 'Colour,Code,Text,Position';
            OptionMembers = Colour,"Code",Text,Position;
        }
        field(5; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(11; "1."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '1.';
        }
        field(12; "2."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '2.';
        }
        field(13; "3."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '3.';
        }
        field(14; "4."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '4.';
        }
        field(15; "5."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '5.';
        }
        field(16; "6."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '6.';
        }
        field(17; "7."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '7.';
        }
        field(18; "8."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '8.';
        }
        field(19; "9."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '9.';
        }
        field(20; "10."; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = '10.';
        }
        field(30; "No. of Textlines"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN Colour Position Mtx Txt" WHERE("Item No." = FIELD("Item No."),
                                                                     Colour = FIELD(Colour),
                                                                     "Colour Postion Matrix Line No." = FIELD("Line No.")));
            Caption = 'No. of Textlines';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Item No.", Colour, "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    /// <summary>
    /// Creates the colour matrix.
    /// </summary>
    /// <param name="ItemCode"></param>
    procedure CreateColourMatrix(ItemCode: Code[10])
    var
        Item: Record Item;
        BETFNColourPositionMatrix: Record "BET FN Colour Position Matrix";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNColourPosition: Record "BET FN Colour Position";
        I: Integer;
        LineNo: Integer;
        PosCode: array[10] of Code[10];
        PosDescr: array[10] of Text[25];
    begin
        Item.Get(ItemCode);
        BETFNColourPositionMatrix.Reset();
        BETFNColourPositionMatrix.SetRange("Item No.", ItemCode);
        BETFNColourPositionMatrix.DeleteAll(true);

        LineNo := 0;
        BETFNColourPosition.Reset();
        BETFNColourPosition.SetRange(BETFNColourPosition."Item No.", Item."No.");

        // 3. Farbzeilen
        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange(BETFNColoursAssigned."Item No.", Item."No.");
        if BETFNColoursAssigned.Find('-') then
            repeat
                BETFNColourPositionMatrix.Init();
                BETFNColourPositionMatrix."Item No." := Item."No.";
                BETFNColourPositionMatrix.Colour := BETFNColoursAssigned."Colour Code";
                LineNo := LineNo + 10000;
                BETFNColourPositionMatrix."Line No." := LineNo;
                BETFNColourPositionMatrix.Text := BETFNColoursAssigned."Colour Description";
                BETFNColourPositionMatrix."Line Type" := BETFNColourPositionMatrix."Line Type"::Colour;
                BETFNColourPositionMatrix.Insert();
            until BETFNColoursAssigned.Next() = 0;
    end;
}

