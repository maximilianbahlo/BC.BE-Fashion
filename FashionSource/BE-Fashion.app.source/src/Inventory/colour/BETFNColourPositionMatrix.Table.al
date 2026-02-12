/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138672 "BET FN Colour Position Matrix"
{

    Caption = 'Colour Position Matrix';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Colour Position Matrix";
    DrillDownPageId = "BET FN Colour Position Matrix";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Colour Position" = r,
                      tabledata "BET FN Colour Position Matrix" = rid,
                      tabledata "BET FN Colours Assigned" = ri,
                      tabledata "Item" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; Colour; Code[35])
        {
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                ColAssi_LT: Record "BET FN Colours Assigned";
            begin
                if ("Line Type" = "Line Type"::Colour) and (Colour <> '') then
                    if ColAssi_LT.Get("Item No.", Colour) then
                        Text := ColAssi_LT."Colour Description"
                    else begin
                        ColAssi_LT.Init();
                        ColAssi_LT."Item No." := "Item No.";
                        ColAssi_LT."Colour Code" := Colour;
                        ColAssi_LT."Colour Description" := CopyStr(Text, 1, MaxStrLen(ColAssi_LT."Colour Description"));
                        ColAssi_LT.Insert();
                    end;
            end;
        }
        field(3; "Text"; Text[120])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the Text.';
        }
        field(4; "Line Type"; Option)
        {
            Caption = 'Line Type';
            OptionCaption = 'Colour,Code,Text,Position';
            OptionMembers = Colour,"Code",Text,Position;
            ToolTip = 'Specifies the Line Type.';
        }
        field(5; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(11; "1."; Text[250])
        {
            Caption = '1.';
            ToolTip = 'Specifies the 1.';
        }
        field(12; "2."; Text[250])
        {
            Caption = '2.';
            ToolTip = 'Specifies the 2.';
        }
        field(13; "3."; Text[250])
        {
            Caption = '3.';
            ToolTip = 'Specifies the 3.';
        }
        field(14; "4."; Text[250])
        {
            Caption = '4.';
            ToolTip = 'Specifies the 4.';
        }
        field(15; "5."; Text[250])
        {
            Caption = '5.';
            ToolTip = 'Specifies the 5.';
        }
        field(16; "6."; Text[250])
        {
            Caption = '6.';
            ToolTip = 'Specifies the 6.';
        }
        field(17; "7."; Text[250])
        {
            Caption = '7.';
            ToolTip = 'Specifies the 7.';
        }
        field(18; "8."; Text[250])
        {
            Caption = '8.';
            ToolTip = 'Specifies the 8.';
        }
        field(19; "9."; Text[250])
        {
            Caption = '9.';
            ToolTip = 'Specifies the 9.';
        }
        field(20; "10."; Text[250])
        {
            Caption = '10.';
            ToolTip = 'Specifies the 10.';
        }
        field(30; "No. of Textlines"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Colour Position Mtx Txt" where("Item No." = field("Item No."),
                                                                     Colour = field(Colour),
                                                                     "Colour Postion Matrix Line No." = field("Line No.")));
            Caption = 'No. of Textlines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Textlines.';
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
        BETFNColourPosition: Record "BET FN Colour Position";
        BETFNColourPositionMatrix: Record "BET FN Colour Position Matrix";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        LineNo: Integer;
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

