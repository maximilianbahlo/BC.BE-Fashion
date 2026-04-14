/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138680 "BET FN Model Property"
{
    //                    - Eintragen/Löschen "Headline Pos. No." Property - OnValidate()
    //                    - Zulassen der Eingabe von mauellen Beschreibungszeilen und Zuordnen zu Kopfzeile

    Caption = 'Model Property';
    DrillDownPageId = "BET FN Model Property";
    LookupPageId = "BET FN Model Property";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Accessory" = r,
                      tabledata "BET FN Material" = r,
                      tabledata "BET FN Material Description" = r,
                      tabledata "BET FN Model Property" = rid,
                      tabledata "BET FN Property Definition" = r,
                      tabledata "BET FN Property Groups" = r,
                      tabledata "BET FN Property Template Line" = r,
                      tabledata "BET FN Property Text Header" = r,
                      tabledata "BET FN Property Text Line" = r;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Text,Number,Material,Accessoire';
            OptionMembers = Text,Number,Material,Accessoire;
            ToolTip = 'Specifies the Type.';
            trigger OnValidate()
            begin
                if (xRec.Type <> Type) and (Property <> '') then
                    Validate(Property, '');
            end;
        }
        field(4; Property; Text[30])
        {
            Caption = 'Property';
            TableRelation = "BET FN Property Definition" where(Type = field(Type));
            ToolTip = 'Specifies the Property.';
            trigger OnValidate()
            var
                PropertyDefinitions_LT: Record "BET FN Property Definition";
            begin
                if Property <> '' then begin
                    Headline := true;
                    "Headline Pos. No." := "Line No.";
                    Validate(Value, '');
                    if Type <> Type::Number then begin
                        PropertyDefinitions_LT.Get(Property);
                        Validate("Property Class", PropertyDefinitions_LT."Property Class");
                    end;
                end else begin
                    Validate("Property Class", '');
                    Validate(Value, '');
                    Headline := false;
                    "Headline Pos. No." := 0;
                end;
            end;
        }
        field(5; Value; Code[10])
        {
            Caption = 'Value';
            TableRelation = if (Type = const(Material),
                                "Property Class" = filter(<> '')) "BET FN Material" where("Class of Material" = field("Property Class"))
            else
            if (Type = const(Material),
                                         "Property Class" = filter(= '')) "BET FN Material"
            else
            if (Type = const(Accessoire),
                                                  "Property Class" = filter(<> '')) "BET FN Accessory" where(Class = field("Property Class"))
            else
            if (Type = const(Accessoire),
                                                           "Property Class" = filter(= '')) "BET FN Accessory"
            else
            if (Type = const(Text),
                                                                    "Property Class" = filter(<> '')) "BET FN Property Text Header" where(Textclass = field("Property Class"))
            else
            if (Type = const(Text),
                                                                             "Property Class" = filter(= '')) "BET FN Property Text Header";
            ToolTip = 'Specifies the Value.';
            trigger OnValidate()
            begin
                InsertDescripLines(Rec, xRec);
            end;
        }
        field(6; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
            trigger OnValidate()
            var
                ModelProperty_LT: Record "BET FN Model Property";
            begin
                if (not Headline) and
                   ("Headline Pos. No." = 0) and
                   (Value = '')
                then begin
                    ModelProperty_LT.Reset();
                    ModelProperty_LT.SetRange("Item No.", "Item No.");
                    ModelProperty_LT.SetFilter("Line No.", '<%1', "Line No.");
                    ModelProperty_LT.SetRange(Headline, true);
                    ModelProperty_LT.FindLast();      // es muss eine Headline über der aktuellen Beschreibungszeile existieren!
                    Type := ModelProperty_LT.Type;
                    "Headline Pos. No." := ModelProperty_LT."Line No.";
                end;
            end;
        }
        field(7; "Description 2"; Text[80])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(9; "Colour Position"; Code[10])
        {
            Caption = 'Colour Position';
            TableRelation = if (Type = const(Material)) "BET FN Colour Position"."Colour Position" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour Position.';
        }
        field(10; "Description Property"; Text[30])
        {

            CalcFormula = lookup("BET FN Property Definition".Description where(Property = field(Property)));
            Caption = 'Description Property';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Description Property.';
        }
        field(11; "Property Group"; Code[20])
        {
            Caption = 'Property Group';
            TableRelation = "BET FN Property Groups";
            ToolTip = 'Specifies the Property Group.';
            trigger OnValidate()
            var
                PropGroup_LT: Record "BET FN Property Groups";
            begin
                if "Property Group" = '' then begin
                    "Property Group Description" := '';
                    "Property Group Description 2" := '';
                end else begin
                    PropGroup_LT.Get(CopyStr("Property Group", 1, MaxStrLen(PropGroup_LT."Code")));
                    "Property Group Description" := PropGroup_LT.Description;
                    "Property Group Description 2" := PropGroup_LT."Description 2";
                end;
            end;
        }
        field(12; "Controlling finished"; Boolean)
        {
            Caption = 'Controlling finished';
            ToolTip = 'Specifies if Controlling is finished.';
            trigger OnValidate()
            begin
                if "Controlling finished" then
                    "Finishing Date" := WorkDate()
                else
                    "Finishing Date" := 0D;
            end;
        }
        field(13; "Finishing Date"; Date)
        {
            Caption = 'Finishing Date';
            ToolTip = 'Specifies the Finishing Date.';
        }
        field(14; "Property Class"; Code[10])
        {
            Caption = 'Property Class';
            TableRelation = if (Type = const(Material)) "BET FN Material Classification"
            else
            if (Type = const(Accessoire)) "BET FN Accessory Class"
            else
            if (Type = const(Text)) "BET FN Property Text Class";
            ToolTip = 'Specifies the Property Class.';
            trigger OnValidate()
            begin
                if Type <> xRec.Type then
                    "Property Class" := '';
            end;
        }
        field(15; Headline; Boolean)
        {
            Caption = 'Headline';
        }
        field(16; "Headline Pos. No."; Integer)
        {
            Caption = 'Headline Pos. No.';
        }
        field(17; "Property Group Description"; Text[30])
        {
            Caption = 'Property Group Description';
            ToolTip = 'Specifies the Property Group Description.';
        }
        field(18; "Property Group Description 2"; Text[30])
        {
            Caption = 'Property Group Description 2';
            ToolTip = 'Specifies the Property Group Description 2.';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; Type, "Item No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ModelProp_LT: Record "BET FN Model Property";
    begin
        if Headline then begin
            ModelProp_LT.Reset();
            ModelProp_LT.SetRange("Item No.", "Item No.");
            ModelProp_LT.SetRange(Headline, false);
            ModelProp_LT.SetRange("Headline Pos. No.", "Line No.");
            if not ModelProp_LT.IsEmpty() then
                ModelProp_LT.DeleteAll();
        end;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;


    /// <summary>
    /// GetTemplate.
    /// </summary>
    /// <param name="ModPropTempl_PT">Record "BET FN Property Template".</param>
    procedure GetTemplate(ModPropTempl_PT: Record "BET FN Property Template")
    var
        ModProp_LT: Record "BET FN Model Property";
        ModPropTemplLine_LT: Record "BET FN Property Template Line";
        NextLine_L: Integer;
    begin
        ModPropTemplLine_LT.Reset();
        ModPropTemplLine_LT.SetRange(Code, ModPropTempl_PT.Code);
        if ModPropTemplLine_LT.Find('-') then begin
            ModProp_LT.Reset();
            ModProp_LT.SetRange(ModProp_LT."Item No.", "Item No.");
            if not ModProp_LT.IsEmpty() then
                ModProp_LT.DeleteAll(true);
            NextLine_L := 0;
            repeat
                NextLine_L := NextLine_L + 10000;
                ModProp_LT.Init();
                ModProp_LT."Item No." := "Item No.";
                ModProp_LT."Line No." := NextLine_L;
                ModProp_LT.Type := ModPropTemplLine_LT.Type;
                ModProp_LT.Property := ModPropTemplLine_LT.Property;
                ModProp_LT."Property Group" := ModPropTemplLine_LT."Property Group";
                ModPropTemplLine_LT.CalcFields("Property Group Description", "Property Group Description 2",
                "Property Class");
                ModProp_LT."Property Group Description" := ModPropTemplLine_LT."Property Group Description";
                ModProp_LT."Property Group Description 2" := ModPropTemplLine_LT."Property Group Description 2";
                ModProp_LT."Property Class" := ModPropTemplLine_LT."Property Class";
                ModProp_LT.Headline := true;
                ModProp_LT."Headline Pos. No." := NextLine_L;
                ModProp_LT.Insert();
            until ModPropTemplLine_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// InsertDescripLines.
    /// </summary>
    /// <param name="ModelProp_PT">VAR Record "BET FN Model Property".</param>
    /// <param name="xModelProp_PT">Record "BET FN Model Property".</param>
    procedure InsertDescripLines(var ModelProp_PT: Record "BET FN Model Property"; xModelProp_PT: Record "BET FN Model Property")
    var
        Acc_LT: Record "BET FN Accessory";
        Material_LT: Record "BET FN Material";
        MatDescr_LT: Record "BET FN Material Description";
        ModelProp_LT: Record "BET FN Model Property";
        PropTextHead_LT: Record "BET FN Property Text Header";
        PropTextLine_LT: Record "BET FN Property Text Line";
        StepWide_L: Decimal;
        LineNo_L: Integer;
        NextLineExists_L: Integer;
        NosLines_L: Integer;
    begin
        ModelProp_PT.TestField(Headline);
        if xModelProp_PT.Value <> ModelProp_PT.Value then begin
            // 1. Löschen alte Einträge
            ModelProp_LT.Reset();
            ModelProp_LT.SetRange("Item No.", ModelProp_PT."Item No.");
            ModelProp_LT.SetRange("Headline Pos. No.", ModelProp_PT."Headline Pos. No.");
            ModelProp_LT.SetRange(Headline, false);
            if not ModelProp_LT.IsEmpty() then
                ModelProp_LT.DeleteAll();
            if ModelProp_PT.Value = '' then begin
                ModelProp_PT.Description := '';
                ModelProp_PT."Description 2" := '';
            end;

            // 2. Nächste Zeile suchen
            ModelProp_LT.Reset();
            ModelProp_LT.SetRange("Item No.", ModelProp_PT."Item No.");
            ModelProp_LT.SetFilter("Line No.", '>%1', ModelProp_PT."Line No.");
            if ModelProp_LT.FindFirst() then
                NextLineExists_L := ModelProp_LT."Line No."
            else
                NextLineExists_L := 0;

            case ModelProp_PT.Type of
                ModelProp_PT.Type::Material:
                    begin
                        if Material_LT.Get(ModelProp_PT.Value) then begin
                            ModelProp_PT.Description := Material_LT.Description;
                            ModelProp_PT."Description 2" := Material_LT."Function";
                        end;
                        MatDescr_LT.Reset();
                        MatDescr_LT.SetRange(Type, MatDescr_LT.Type::Material);
                        MatDescr_LT.SetRange("Source Code", Value);
                        if MatDescr_LT.Find('-') then begin
                            NosLines_L := MatDescr_LT.Count();
                            if NextLineExists_L = 0 then
                                StepWide_L := 10000
                            else
                                StepWide_L := Round((NextLineExists_L - ModelProp_PT."Line No.") / (NosLines_L + 1), 1.0, '<');

                            LineNo_L := ModelProp_PT."Line No.";
                            ModelProp_LT.Reset();
                            repeat
                                ModelProp_LT.Init();
                                ModelProp_LT.TransferFields(ModelProp_PT);
                                LineNo_L := LineNo_L + StepWide_L;
                                ModelProp_LT."Line No." := LineNo_L;
                                ModelProp_LT.Headline := false;
                                ModelProp_LT.Description := MatDescr_LT.Text;
                                ModelProp_LT."Description 2" := '';
                                ModelProp_LT.Property := '';
                                ModelProp_LT.Value := '';
                                ModelProp_LT."Property Group" := '';
                                ModelProp_LT."Property Group Description" := '';
                                ModelProp_LT."Property Group Description 2" := '';
                                ModelProp_LT."Property Class" := '';
                                ModelProp_LT.Insert();
                            until MatDescr_LT.Next() = 0;
                        end;
                    end;
                ModelProp_PT.Type::Accessoire:
                    begin
                        if Acc_LT.Get(ModelProp_PT.Value) then begin
                            ModelProp_PT.Description := Acc_LT.Description;
                            ModelProp_PT."Description 2" := Acc_LT."Description 2";
                        end;
                        MatDescr_LT.Reset();
                        MatDescr_LT.SetRange(Type, MatDescr_LT.Type::Accessoire);
                        MatDescr_LT.SetRange("Source Code", Value);
                        if MatDescr_LT.Find('-') then begin
                            NosLines_L := MatDescr_LT.Count();
                            if NextLineExists_L = 0 then
                                StepWide_L := 10000
                            else
                                StepWide_L := Round((NextLineExists_L - ModelProp_PT."Line No.") / (NosLines_L + 1), 1.0, '<');

                            LineNo_L := ModelProp_PT."Line No.";
                            ModelProp_LT.Reset();
                            repeat
                                ModelProp_LT.Init();
                                ModelProp_LT.TransferFields(ModelProp_PT);
                                LineNo_L := LineNo_L + StepWide_L;
                                ModelProp_LT."Line No." := LineNo_L;
                                ModelProp_LT.Headline := false;
                                ModelProp_LT.Description := MatDescr_LT.Text;
                                ModelProp_LT."Description 2" := '';
                                ModelProp_LT.Property := '';
                                ModelProp_LT.Value := '';
                                ModelProp_LT."Property Group" := '';
                                ModelProp_LT."Property Group Description" := '';
                                ModelProp_LT."Property Group Description 2" := '';
                                ModelProp_LT."Property Class" := '';
                                ModelProp_LT.Insert();
                            until MatDescr_LT.Next() = 0;
                        end;
                    end;
                ModelProp_PT.Type::Text:
                    begin
                        if PropTextHead_LT.Get(ModelProp_PT.Value) then
                            ModelProp_PT.Description := PropTextHead_LT.Description2;
                        MatDescr_LT.Reset();
                        PropTextLine_LT.SetRange("Text Code", Value);
                        if PropTextLine_LT.Find('-') then begin
                            NosLines_L := PropTextLine_LT.Count();
                            if NextLineExists_L = 0 then
                                StepWide_L := 10000
                            else
                                StepWide_L := Round((NextLineExists_L - ModelProp_PT."Line No.") / (NosLines_L + 1), 1.0, '<');

                            LineNo_L := ModelProp_PT."Line No.";
                            ModelProp_LT.Reset();
                            repeat
                                ModelProp_LT.Init();
                                ModelProp_LT.TransferFields(ModelProp_PT);
                                LineNo_L := LineNo_L + StepWide_L;
                                ModelProp_LT."Line No." := LineNo_L;
                                ModelProp_LT.Headline := false;
                                ModelProp_LT.Description := PropTextLine_LT.Text2;
                                ModelProp_LT."Description 2" := '';
                                ModelProp_LT.Property := '';
                                ModelProp_LT.Value := '';
                                ModelProp_LT."Property Group" := '';
                                ModelProp_LT."Property Group Description" := '';
                                ModelProp_LT."Property Group Description 2" := '';
                                ModelProp_LT."Property Class" := '';
                                ModelProp_LT.Insert();
                            until PropTextLine_LT.Next() = 0;
                        end;
                    end;
            end;
        end;
    end;
}

