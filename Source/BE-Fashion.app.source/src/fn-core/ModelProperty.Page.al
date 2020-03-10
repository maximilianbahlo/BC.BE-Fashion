page 5138708 "Model Property"
{
    AutoSplitKey = true;
    Caption = 'Model Property';
    PageType = List;
    SourceTable = "Model Property";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Property Group"; "Property Group")
                {
                    Visible = false;
                }
                field("Property Group Description"; "Property Group Description")
                {
                    Visible = false;
                }
                field("Property Group Description 2"; "Property Group Description 2")
                {
                    Visible = false;
                }
                field(Type; Type)
                {
                    Style = Strong;
                    StyleExpr = TypeEmphasize;
                }
                field(Property; Property)
                {
                    Style = Strong;
                    StyleExpr = PropertyEmphasize;

                    trigger OnValidate()
                    begin
                        PropertyOnAfterValidate();
                    end;
                }
                field("Description Property"; "Description Property")
                {
                    Style = Strong;
                    StyleExpr = "Description PropertyEmphasize";
                }
                field("Property Class"; "Property Class")
                {
                    Style = Strong;
                    StyleExpr = "Property ClassEmphasize";
                }
                field("Colour Position"; "Colour Position")
                {
                }
                field(Value; Value)
                {
                    Style = Strong;
                    StyleExpr = ValueEmphasize;

                    trigger OnValidate()
                    begin
                        ValueOnAfterValidate();
                    end;
                }
                field(Description; Description)
                {
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Controlling finished"; "Controlling finished")
                {
                    Visible = false;
                }
                field("Finishing Date"; "Finishing Date")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Get &Template")
                {
                    Caption = 'Get &Template';
                    Image = ApplyTemplate;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ModPropTempl_LT: Record "Property Template";
                        GettemplateForItemQst: Label 'Get Template %1 for Item %2 (Existing lines will be deleted)?', Comment = '%1 %2';
                    begin
                        ModPropTempl_LT.Reset();
                        if Page.RunModal(Page::"Property Template", ModPropTempl_LT) = Action::LookupOK then begin
                            if not Confirm(GettemplateForItemQst, false, ModPropTempl_LT.Code, GetFilter("Item No.")) then
                                exit;
                            GetTemplate(ModPropTempl_LT);
                        end;
                    end;
                }
                separator(Action1119402001)
                {
                }
                action("Delete empty records")
                {
                    Caption = 'Delete empty records';
                    Image = Delete;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        ModProp_GT.Reset();
                        ModProp_GT.SetRange(ModProp_GT."Item No.", "Item No.");
                        if ModProp_GT.Find('-') then
                            repeat
                                if (ModProp_GT.Value = '') and (ModProp_GT.Description = '') and (ModProp_GT."Description 2" = '') then
                                    ModProp_GT.Delete();
                            until ModProp_GT.Next() = 0;
                    end;
                }
                action("Copy properties")
                {
                    Caption = 'Copy properties';
                    Image = Copy;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+K';

                    trigger OnAction()
                    var
                        ModProp_LT: Record "Model Property";
                        ModProp2_LT: Record "Model Property";
                        Item_LT: Record Item;
                        NextLine_L: Integer;
                        Window_L: Dialog;
                        Count1: Integer;
                        a: Integer;
                        b: Integer;
                        CopyPropertiesNotAllowedErr: Label 'To copy properties is allowed only from other items.';
                    begin
                        Item_LT.Reset();
                        if Page.RunModal(0, Item_LT) = Action::LookupOK then begin
                            if Item_LT."No." = "Item No." then
                                Error(CopyPropertiesNotAllowedErr);
                            Window_L.Open('Eigenschaftszeile     #1########## @2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@\' +
                                         'Eigenschaftstextzeile #3########## @4@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');

                            a := 0;
                            ModProp_LT.Reset();
                            ModProp_LT.SetRange("Item No.", "Item No.");
                            if ModProp_LT.Find('+') then
                                NextLine_L := ModProp_LT."Line No." + 10000
                            else
                                NextLine_L := 10000;

                            ModProp_LT.Reset();
                            ModProp2_LT.Reset();
                            ModProp2_LT.SetRange("Item No.", Item_LT."No.");
                            Count1 := ModProp2_LT.Count();
                            if ModProp2_LT.Find('-') then
                                repeat
                                    b := 0;
                                    Window_L.Update(1, ModProp2_LT."Line No.");
                                    a += 1;
                                    Window_L.Update(2, Round(a * 9999 / Count1, 1));
                                    ModProp_LT := ModProp2_LT;
                                    ModProp_LT."Item No." := "Item No.";
                                    ModProp_LT."Line No." := NextLine_L;
                                    NextLine_L += 10000;
                                    ModProp_LT.Insert();
                                until ModProp2_LT.Next() = 0;
                            Window_L.Close();
                        end;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        TypeOnFormat();
        PropertyOnFormat();
        DescriptionPropertyOnFormat();
        PropertyClassOnFormat();
        ValueOnFormat();
        DescriptionOnFormat();
    end;

    var
        ModProp_GT: Record "Model Property";
        [InDataSet]
        TypeEmphasize: Boolean;
        [InDataSet]
        PropertyEmphasize: Boolean;
        [InDataSet]
        "Description PropertyEmphasize": Boolean;
        [InDataSet]
        "Property ClassEmphasize": Boolean;
        [InDataSet]
        ValueEmphasize: Boolean;
        [InDataSet]
        DescriptionEmphasize: Boolean;

    local procedure PropertyOnAfterValidate()
    begin
        CurrPage.Update();
        CalcFields("Description Property");
    end;

    local procedure ValueOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure TypeOnFormat()
    begin
        TypeEmphasize := Headline;
    end;

    local procedure PropertyOnFormat()
    begin
        PropertyEmphasize := Headline;
    end;

    local procedure DescriptionPropertyOnFormat()
    begin
        "Description PropertyEmphasize" := Headline;
    end;

    local procedure PropertyClassOnFormat()
    begin
        "Property ClassEmphasize" := Headline;
    end;

    local procedure ValueOnFormat()
    begin
        ValueEmphasize := Headline;
    end;

    local procedure DescriptionOnFormat()
    begin
        DescriptionEmphasize := Headline;
    end;
}

