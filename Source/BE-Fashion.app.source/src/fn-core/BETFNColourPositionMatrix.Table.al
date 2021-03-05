/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138672 "BET FN Colour Position Matrix"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Colour Position Matrix';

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
            Caption = 'Colour';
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


    [Scope('OnPrem')]
    procedure ErrichteFarbmatrix(ItemCode_P: Code[10])
    var
        ColourPosMx_LT: Record "BET FN Colour Position Matrix";
        Item2: Record Item;
        ColAssi_LT: Record "BET FN Colours Assigned";
        ColourPos_LT: Record "BET FN Colour Position";
        i: Integer;
        LineNo_L: Integer;
        PosCode_L: array[10] of Code[10];
        PosDescr_L: array[10] of Text[25];
    begin
        Item2.Get(ItemCode_P);
        ColourPosMx_LT.Reset();
        ColourPosMx_LT.SetRange("Item No.", ItemCode_P);
        ColourPosMx_LT.DeleteAll(true);

        LineNo_L := 0;
        ColourPos_LT.Reset();
        ColourPos_LT.SetRange(ColourPos_LT."Item No.", Item2."No.");

        // 1. Code-Zeile (A,B,C,...)
        if ColourPos_LT.Find('-') then begin
            Clear(PosCode_L);
            i := 0;
            repeat
                i := i + 1;
                PosCode_L[i] := ColourPos_LT."Colour Position";
                PosDescr_L[i] := CopyStr(ColourPos_LT.Description, 1, 29);
            until (i > 10) or (ColourPos_LT.Next() = 0);
            ColourPosMx_LT.Init();
            ColourPosMx_LT."Item No." := Item2."No.";
            ColourPosMx_LT.Colour := '';
            LineNo_L := LineNo_L + 10000;
            ColourPosMx_LT."Line No." := LineNo_L;
            ColourPosMx_LT.Text := '';
            ColourPosMx_LT."Line Type" := ColourPosMx_LT."Line Type"::Code;
            ColourPosMx_LT."1." := PosCode_L[1];
            ColourPosMx_LT."2." := PosCode_L[2];
            ColourPosMx_LT."3." := PosCode_L[3];
            ColourPosMx_LT."4." := PosCode_L[4];
            ColourPosMx_LT."5." := PosCode_L[5];
            ColourPosMx_LT."6." := PosCode_L[6];
            ColourPosMx_LT."7." := PosCode_L[7];
            ColourPosMx_LT."8." := PosCode_L[8];
            ColourPosMx_LT."9." := PosCode_L[9];
            ColourPosMx_LT."10." := PosCode_L[10];
            ColourPosMx_LT.Insert();

            // 2. Code-Beschreibung
            ColourPosMx_LT.Init();
            ColourPosMx_LT."Item No." := Item2."No.";
            ColourPosMx_LT.Colour := '';
            LineNo_L := LineNo_L + 10000;
            ColourPosMx_LT."Line No." := LineNo_L;
            ColourPosMx_LT.Text := '';
            ColourPosMx_LT."Line Type" := ColourPosMx_LT."Line Type"::Position;
            ColourPosMx_LT."1." := PosDescr_L[1];
            ColourPosMx_LT."2." := PosDescr_L[2];
            ColourPosMx_LT."3." := PosDescr_L[3];
            ColourPosMx_LT."4." := PosDescr_L[4];
            ColourPosMx_LT."5." := PosDescr_L[5];
            ColourPosMx_LT."6." := PosDescr_L[6];
            ColourPosMx_LT."7." := PosDescr_L[7];
            ColourPosMx_LT."8." := PosDescr_L[8];
            ColourPosMx_LT."9." := PosDescr_L[9];
            ColourPosMx_LT."10." := PosDescr_L[10];
            ColourPosMx_LT.Insert();

        end;

        // 3. Farbzeilen
        ColAssi_LT.Reset();
        ColAssi_LT.SetRange(ColAssi_LT."Item No.", Item2."No.");
        if ColAssi_LT.Find('-') then begin
            repeat
                ColourPosMx_LT.Init();
                ColourPosMx_LT."Item No." := Item2."No.";
                ColourPosMx_LT.Colour := ColAssi_LT."Colour Code";
                LineNo_L := LineNo_L + 10000;
                ColourPosMx_LT."Line No." := LineNo_L;
                ColourPosMx_LT.Text := ColAssi_LT."Colour Description";
                ColourPosMx_LT."Line Type" := ColourPosMx_LT."Line Type"::Colour;
                ColourPosMx_LT.Insert();
            until ColAssi_LT.Next() = 0;
        end;
    end;
}

