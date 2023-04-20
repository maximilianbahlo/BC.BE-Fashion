/// <summary>
/// [generic-matrix]
/// Modules: 
/// </summary>
page 5232667 "BET FN Generic Matrix"
{
    ApplicationArea = All;
    Caption = 'Generic Matrix';
    UsageCategory = Administration;
    PageType = Worksheet;
    SourceTable = "BET FN Generic Matrix";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                FreezeColumn = "Total Quantity";
                ShowCaption = false;

                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line Type field.';
                    Editable = false;
                    Style = Standard;
                    Width = 15;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size Run Code field.';
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Code field.';
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Colour Description field.';
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                    Width = 15;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Code field.';
                    Editable = false;
                    Style = StandardAccent;
                    Width = 6;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Quantity field.';
                    Editable = false;
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    StyleExpr = MasterDataStyleTxt;
                    Width = 9;
                }
                field("Field 1"; Rec."Field 1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 1 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    Visible = isVisibleField01;
                    CaptionClass = SizeCaptionArray[1];
                    Width = 5;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 1", Rec."Selection of F01", Rec.FieldNo("Field 1"));
                    end;
                }
                field("Selection of F01"; Rec."Selection of F01")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F01 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[1];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField01;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F01", Rec.FieldNo("Field 1"));
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 2 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[2];
                    Width = 5;
                    Visible = isVisibleField02;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 2", Rec."Selection of F02", Rec.FieldNo("Field 2"));
                    end;
                }
                field("Selection of F02"; Rec."Selection of F02")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F02 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[2];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField02;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F02", Rec.FieldNo("Field 2"));
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 3 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[3];
                    Width = 5;
                    Visible = isVisibleField03;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 3", Rec."Selection of F03", Rec.FieldNo("Field 3"));
                    end;
                }
                field("Selection of F03"; Rec."Selection of F03")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F03 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[3];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField03;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F03", Rec.FieldNo("Field 3"));
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 4 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[4];
                    Width = 5;
                    Visible = isVisibleField04;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 4", Rec."Selection of F04", Rec.FieldNo("Field 4"));
                    end;
                }
                field("Selection of F04"; Rec."Selection of F04")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F04 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[4];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField04;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F04", Rec.FieldNo("Field 4"));
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 5 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[5];
                    Width = 5;
                    Visible = isVisibleField05;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 5", Rec."Selection of F05", Rec.FieldNo("Field 5"));
                    end;
                }
                field("Selection of F05"; Rec."Selection of F05")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F05 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[5];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField05;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F05", Rec.FieldNo("Field 5"));
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 6 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[6];
                    Width = 5;
                    Visible = isVisibleField06;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 6", Rec."Selection of F06", Rec.FieldNo("Field 6"));
                    end;
                }
                field("Selection of F06"; Rec."Selection of F06")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F06 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[6];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField06;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F06", Rec.FieldNo("Field 6"));
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 7 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[7];
                    Width = 5;
                    Visible = isVisibleField07;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 7", Rec."Selection of F07", Rec.FieldNo("Field 7"));
                    end;
                }
                field("Selection of F07"; Rec."Selection of F07")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F07 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[7];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField07;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F07", Rec.FieldNo("Field 7"));
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 8 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[8];
                    Width = 5;
                    Visible = isVisibleField08;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 8", Rec."Selection of F08", Rec.FieldNo("Field 8"));
                    end;
                }
                field("Selection of F08"; Rec."Selection of F08")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F08 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[8];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField08;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F08", Rec.FieldNo("Field 8"));
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 9 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[9];
                    Width = 5;
                    Visible = isVisibleField09;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 9", Rec."Selection of F09", Rec.FieldNo("Field 9"));
                    end;
                }
                field("Selection of F09"; Rec."Selection of F09")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F09 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[9];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField09;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F09", Rec.FieldNo("Field 9"));
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 10 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[10];
                    Width = 5;
                    Visible = isVisibleField10;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 10", Rec."Selection of F10", Rec.FieldNo("Field 10"));
                    end;
                }
                field("Selection of F10"; Rec."Selection of F10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F10 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[10];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField10;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F10", Rec.FieldNo("Field 10"));
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 11 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[11];
                    Width = 5;
                    Visible = isVisibleField11;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 11", Rec."Selection of F11", Rec.FieldNo("Field 11"));
                    end;
                }
                field("Selection of F11"; Rec."Selection of F11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F11 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[11];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField11;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F11", Rec.FieldNo("Field 11"));
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 12 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[12];
                    Width = 5;
                    Visible = isVisibleField12;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 12", Rec."Selection of F12", Rec.FieldNo("Field 12"));
                    end;
                }
                field("Selection of F12"; Rec."Selection of F12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F12 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[12];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField12;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F12", Rec.FieldNo("Field 12"));
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 13 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[13];
                    Width = 5;
                    Visible = isVisibleField13;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 13", Rec."Selection of F13", Rec.FieldNo("Field 13"));
                    end;
                }
                field("Selection of F13"; Rec."Selection of F13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F13 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[13];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField13;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F13", Rec.FieldNo("Field 13"));
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 14 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[14];
                    Width = 5;
                    Visible = isVisibleField14;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 14", Rec."Selection of F14", Rec.FieldNo("Field 14"));
                    end;
                }
                field("Selection of F14"; Rec."Selection of F14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F14 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[14];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField14;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F14", Rec.FieldNo("Field 14"));
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 15 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[15];
                    Width = 5;
                    Visible = isVisibleField15;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 15", Rec."Selection of F15", Rec.FieldNo("Field 15"));
                    end;
                }
                field("Selection of F15"; Rec."Selection of F15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F15 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[15];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField15;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F15", Rec.FieldNo("Field 15"));
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 16 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[16];
                    Width = 5;
                    Visible = isVisibleField16;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 16", Rec."Selection of F16", Rec.FieldNo("Field 16"));
                    end;
                }
                field("Selection of F16"; Rec."Selection of F16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F16 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[16];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField16;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F16", Rec.FieldNo("Field 16"));
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 17 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[17];
                    Width = 5;
                    Visible = isVisibleField17;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 17", Rec."Selection of F17", Rec.FieldNo("Field 17"));
                    end;
                }
                field("Selection of F17"; Rec."Selection of F17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F17 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[17];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField17;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F17", Rec.FieldNo("Field 17"));
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 18 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[18];
                    Width = 5;
                    Visible = isVisibleField18;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 18", Rec."Selection of F18", Rec.FieldNo("Field 18"));
                    end;
                }
                field("Selection of F18"; Rec."Selection of F18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F18 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[18];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField18;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F18", Rec.FieldNo("Field 18"));
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 19 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[19];
                    Width = 5;
                    Visible = isVisibleField19;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 19", Rec."Selection of F19", Rec.FieldNo("Field 19"));
                    end;
                }
                field("Selection of F19"; Rec."Selection of F19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F19 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[19];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField19;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F19", Rec.FieldNo("Field 19"));
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 20 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[20];
                    Width = 5;
                    Visible = isVisibleField20;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 20", Rec."Selection of F20", Rec.FieldNo("Field 20"));
                    end;
                }
                field("Selection of F20"; Rec."Selection of F20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F20 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[20];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField20;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F20", Rec.FieldNo("Field 20"));
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 21 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[21];
                    Width = 5;
                    Visible = isVisibleField21;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 21", Rec."Selection of F21", Rec.FieldNo("Field 21"));
                    end;
                }
                field("Selection of F21"; Rec."Selection of F21")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F21 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[21];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField21;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F21", Rec.FieldNo("Field 21"));
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 22 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[22];
                    Width = 5;
                    Visible = isVisibleField22;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 22", Rec."Selection of F22", Rec.FieldNo("Field 22"));
                    end;
                }
                field("Selection of F22"; Rec."Selection of F22")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F22 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[22];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField22;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F22", Rec.FieldNo("Field 22"));
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 23 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[23];
                    Width = 5;
                    Visible = isVisibleField23;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 23", Rec."Selection of F23", Rec.FieldNo("Field 23"));
                    end;
                }
                field("Selection of F23"; Rec."Selection of F23")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F23 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[23];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField23;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F23", Rec.FieldNo("Field 23"));
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 24 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[24];
                    Width = 5;
                    Visible = isVisibleField24;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 24", Rec."Selection of F24", Rec.FieldNo("Field 24"));
                    end;
                }
                field("Selection of F24"; Rec."Selection of F24")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F24 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[24];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField24;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F24", Rec.FieldNo("Field 24"));
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 25 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[25];
                    Width = 5;
                    Visible = isVisibleField25;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 25", Rec."Selection of F25", Rec.FieldNo("Field 25"));
                    end;
                }
                field("Selection of F25"; Rec."Selection of F25")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F25 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[25];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField25;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F25", Rec.FieldNo("Field 25"));
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 26 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[26];
                    Width = 5;
                    Visible = isVisibleField26;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 26", Rec."Selection of F26", Rec.FieldNo("Field 26"));
                    end;
                }
                field("Selection of F26"; Rec."Selection of F26")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F26 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[26];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField26;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F26", Rec.FieldNo("Field 26"));
                    end;
                }
                field("Field 27"; Rec."Field 27")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 27 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[27];
                    Width = 5;
                    Visible = isVisibleField27;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 27", Rec."Selection of F27", Rec.FieldNo("Field 27"));
                    end;
                }
                field("Selection of F27"; Rec."Selection of F27")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F27 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[27];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField27;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F27", Rec.FieldNo("Field 27"));
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 28 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[28];
                    Width = 5;
                    Visible = isVisibleField28;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 28", Rec."Selection of F28", Rec.FieldNo("Field 28"));
                    end;
                }
                field("Selection of F28"; Rec."Selection of F28")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F28 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[28];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField28;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F28", Rec.FieldNo("Field 28"));
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 29 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[29];
                    Width = 5;
                    Visible = isVisibleField29;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 29", Rec."Selection of F29", Rec.FieldNo("Field 29"));
                    end;
                }
                field("Selection of F29"; Rec."Selection of F29")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F29 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[29];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField29;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F29", Rec.FieldNo("Field 29"));
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 30 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[30];
                    Width = 5;
                    Visible = isVisibleField30;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 30", Rec."Selection of F30", Rec.FieldNo("Field 30"));
                    end;
                }
                field("Selection of F30"; Rec."Selection of F30")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F30 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[30];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField30;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F30", Rec.FieldNo("Field 30"));
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 31 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[31];
                    Width = 5;
                    Visible = isVisibleField31;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 31", Rec."Selection of F31", Rec.FieldNo("Field 31"));
                    end;
                }
                field("Selection of F31"; Rec."Selection of F31")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F31 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[31];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField31;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F31", Rec.FieldNo("Field 31"));
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 32 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[32];
                    Width = 5;
                    Visible = isVisibleField32;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 32", Rec."Selection of F32", Rec.FieldNo("Field 32"));
                    end;
                }
                field("Selection of F32"; Rec."Selection of F32")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F32 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[32];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField32;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F32", Rec.FieldNo("Field 32"));
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 33 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[33];
                    Width = 5;
                    Visible = isVisibleField33;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 33", Rec."Selection of F33", Rec.FieldNo("Field 33"));
                    end;
                }
                field("Selection of F33"; Rec."Selection of F33")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F33 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[33];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField33;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F33", Rec.FieldNo("Field 33"));
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 34 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[34];
                    Width = 5;
                    Visible = isVisibleField34;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 34", Rec."Selection of F34", Rec.FieldNo("Field 34"));
                    end;
                }
                field("Selection of F34"; Rec."Selection of F34")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F34 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[34];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField34;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F34", Rec.FieldNo("Field 34"));
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 35 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[35];
                    Width = 5;
                    Visible = isVisibleField35;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 35", Rec."Selection of F35", Rec.FieldNo("Field 35"));
                    end;
                }
                field("Selection of F35"; Rec."Selection of F35")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F35 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[35];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField35;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F35", Rec.FieldNo("Field 35"));
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 36 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[36];
                    Width = 5;
                    Visible = isVisibleField36;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 36", Rec."Selection of F36", Rec.FieldNo("Field 36"));
                    end;
                }
                field("Selection of F36"; Rec."Selection of F36")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F36 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[36];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField36;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F36", Rec.FieldNo("Field 36"));
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 37 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[37];
                    Width = 5;
                    Visible = isVisibleField37;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 37", Rec."Selection of F37", Rec.FieldNo("Field 37"));
                    end;
                }
                field("Selection of F37"; Rec."Selection of F37")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F37 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[37];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField37;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F37", Rec.FieldNo("Field 37"));
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 38 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[38];
                    Width = 5;
                    Visible = isVisibleField38;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 38", Rec."Selection of F38", Rec.FieldNo("Field 38"));
                    end;
                }
                field("Selection of F38"; Rec."Selection of F38")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F38 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[38];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField38;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F38", Rec.FieldNo("Field 38"));
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 39 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[39];
                    Width = 5;
                    Visible = isVisibleField39;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 39", Rec."Selection of F39", Rec.FieldNo("Field 39"));

                    end;
                }
                field("Selection of F39"; Rec."Selection of F39")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F39 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[39];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField39;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F39", Rec.FieldNo("Field 39"));
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Size 40 field.';
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = SizeCaptionArray[40];
                    Width = 5;
                    Visible = isVisibleField40;

                    trigger OnAssistEdit()
                    begin
                        IncreaseSelection(Rec."Field 40", Rec."Selection of F40", Rec.FieldNo("Field 40"));
                    end;
                }
                field("Selection of F40"; Rec."Selection of F40")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the value of the Selection of F40 field';
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = SizeSelectionCaptionArray[40];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField40;
                    trigger OnAssistEdit()
                    begin
                        DecreaseSelection(Rec."Selection of F40", Rec.FieldNo("Field 40"));
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        TempBETFNGenericMatrix: Record "BET FN Generic Matrix" temporary;
    begin
        TempBETFNGenericMatrix.Copy(Rec, true);
        if TempBETFNGenericMatrix.Get(Rec."Size Line No.") then
            SetSizeCaption(TempBETFNGenericMatrix);
    end;

    trigger OnAfterGetRecord()
    begin
        Clear(SizeCaptionArray);
        Clear(SizeSelectionCaptionArray);
        MasterDataStyleTxt := SetMasterDataStyle();
        StyleTxt := SetSizeStyle();
        IsEditable := SetEditable();
    end;

    var
        TempBETFNGenericMatrixSaveSelection: Record "BET FN Generic Matrix" temporary;
        MasterDataStyleTxt: Text;
        StyleTxt: Text;
        IsEditable: Boolean;
        SizeCaptionArray: Array[40] of Text[50];
        SizeSelectionCaptionArray: Array[40] of Text[50];

        [InDataSet]
        isVisibleField01: boolean;
        [InDataSet]
        isVisibleField02: boolean;
        [InDataSet]
        isVisibleField03: boolean;
        [InDataSet]
        isVisibleField04: boolean;
        [InDataSet]
        isVisibleField05: boolean;
        [InDataSet]
        isVisibleField06: boolean;
        [InDataSet]
        isVisibleField07: boolean;
        [InDataSet]
        isVisibleField08: boolean;
        [InDataSet]
        isVisibleField09: boolean;
        [InDataSet]
        isVisibleField10: boolean;
        [InDataSet]
        isVisibleField11: boolean;
        [InDataSet]
        isVisibleField12: boolean;
        [InDataSet]
        isVisibleField13: boolean;
        [InDataSet]
        isVisibleField14: boolean;
        [InDataSet]
        isVisibleField15: boolean;
        [InDataSet]
        isVisibleField16: boolean;
        [InDataSet]
        isVisibleField17: boolean;
        [InDataSet]
        isVisibleField18: boolean;
        [InDataSet]
        isVisibleField19: boolean;
        [InDataSet]
        isVisibleField20: boolean;
        [InDataSet]
        isVisibleField21: boolean;
        [InDataSet]
        isVisibleField22: boolean;
        [InDataSet]
        isVisibleField23: boolean;
        [InDataSet]
        isVisibleField24: boolean;
        [InDataSet]
        isVisibleField25: boolean;
        [InDataSet]
        isVisibleField26: boolean;
        [InDataSet]
        isVisibleField27: boolean;
        [InDataSet]
        isVisibleField28: boolean;
        [InDataSet]
        isVisibleField29: boolean;
        [InDataSet]
        isVisibleField30: boolean;
        [InDataSet]
        isVisibleField31: boolean;
        [InDataSet]
        isVisibleField32: boolean;
        [InDataSet]
        isVisibleField33: boolean;
        [InDataSet]
        isVisibleField34: boolean;
        [InDataSet]
        isVisibleField35: boolean;
        [InDataSet]
        isVisibleField36: boolean;
        [InDataSet]
        isVisibleField37: boolean;
        [InDataSet]
        isVisibleField38: boolean;
        [InDataSet]
        isVisibleField39: boolean;
        [InDataSet]
        isVisibleField40: boolean;

    procedure DisplaySizes(NoOfSizes: Integer)
    begin
        isVisibleField01 := NoOfSizes > 0;
        isVisibleField02 := NoOfSizes > 1;
        isVisibleField03 := NoOfSizes > 2;
        isVisibleField04 := NoOfSizes > 3;
        isVisibleField05 := NoOfSizes > 4;
        isVisibleField06 := NoOfSizes > 5;
        isVisibleField07 := NoOfSizes > 6;
        isVisibleField08 := NoOfSizes > 7;
        isVisibleField09 := NoOfSizes > 8;
        isVisibleField10 := NoOfSizes > 9;
        isVisibleField11 := NoOfSizes > 10;
        isVisibleField12 := NoOfSizes > 11;
        isVisibleField13 := NoOfSizes > 12;
        isVisibleField14 := NoOfSizes > 13;
        isVisibleField15 := NoOfSizes > 14;
        isVisibleField16 := NoOfSizes > 15;
        isVisibleField17 := NoOfSizes > 16;
        isVisibleField18 := NoOfSizes > 17;
        isVisibleField19 := NoOfSizes > 18;
        isVisibleField20 := NoOfSizes > 19;
        isVisibleField21 := NoOfSizes > 20;
        isVisibleField22 := NoOfSizes > 21;
        isVisibleField23 := NoOfSizes > 22;
        isVisibleField24 := NoOfSizes > 23;
        isVisibleField25 := NoOfSizes > 24;
        isVisibleField26 := NoOfSizes > 25;
        isVisibleField27 := NoOfSizes > 26;
        isVisibleField28 := NoOfSizes > 27;
        isVisibleField29 := NoOfSizes > 28;
        isVisibleField30 := NoOfSizes > 29;
        isVisibleField31 := NoOfSizes > 30;
        isVisibleField32 := NoOfSizes > 31;
        isVisibleField33 := NoOfSizes > 32;
        isVisibleField34 := NoOfSizes > 33;
        isVisibleField35 := NoOfSizes > 34;
        isVisibleField36 := NoOfSizes > 35;
        isVisibleField37 := NoOfSizes > 36;
        isVisibleField38 := NoOfSizes > 37;
        isVisibleField39 := NoOfSizes > 38;
        isVisibleField40 := NoOfSizes > 39;
    end;
    /// <summary>
    /// 
    /// </summary>
    /// <param name="LocationGroupCode">Necessary</param>
    /// <param name="ItemCode">Necessary</param>
    /// <param name="SizeRunCode">Optional</param>
    /// <param name="ColourCode">Optional</param>
    /// <param name="Date">Optional, default Workdate</param>
    procedure CreateMatrix(LocationGroupCode: Code[10]; ItemCode: Code[10]; SizeRunCode: Code[10]; ColourCode: Code[35]; Date: Date; OwnLocation: Code[10])
    var
        BETFNGenericMatrixMgt: Codeunit "BET FN Generic Matrix Mgt";
        NoOfSizes: Integer;
    begin
        BETFNGenericMatrixMgt.SetFilter(LocationGroupCode, ItemCode, SizeRunCode, ColourCode, Date, OwnLocation);
        NoOfSizes := BETFNGenericMatrixMgt.CreateMatrix(Rec);
        DisplaySizes(NoOfSizes);
    end;

    local procedure SetSizeStyle(): Text
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSetSizeStyle(Rec, IsHandled);
        if IsHandled then
            exit;

        case Rec."Line Type" of
            Rec."Line Type"::"Location-Item-SizeRun":
                exit('Strong');
            Rec."Line Type"::Availability:
                exit('Standard');
            Rec."Line Type"::Inventory:
                exit('Standard');
            Rec."Line Type"::Input:
                exit('StrongAccent');
            else
                exit('Standard');
        end;
    end;

    local procedure SetMasterDataStyle(): Text
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSetMasterDataStyle(Rec, IsHandled);
        if IsHandled then
            exit;

        case Rec."Line Type" of
            Rec."Line Type"::"Location-Item-SizeRun":
                exit('Strong');
            Rec."Line Type"::Availability:
                exit('Strong');
            Rec."Line Type"::Inventory:
                exit('Strong');
            Rec."Line Type"::Input:
                exit('Strong');
            else
                exit('Standard');
        end;
    end;

    local procedure SetEditable(): Boolean
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSetEditable(Rec, IsHandled);
        if IsHandled then
            exit;

        case Rec."Line Type" of
            Rec."Line Type"::"Location-Item-SizeRun":
                exit(false);
            Rec."Line Type"::Availability:
                exit(false);
            Rec."Line Type"::Inventory:
                exit(false);
            Rec."Line Type"::Input:
                exit(true);
            else
                exit(false);
        end;
    end;

    local procedure SetSizeCaption(TempBETFNGenericMatrix: Record "BET FN Generic Matrix")
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
        I: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSetSizeCaption(Rec, IsHandled);
        if IsHandled then
            exit;

        RecRef.GetTable(TempBETFNGenericMatrix);

        for I := 1 to 40 do begin
            if RecRef.FieldExist(I + 1000) then begin
                FieldRef := RecRef.Field(I + 1000);
                SizeCaptionArray[I] := FieldRef.Value();
                SizeSelectionCaptionArray[I] := StrSubstNo('Select %1', FieldRef.Value());
            end;
        end;
    end;

    /// <summary>
    /// Increase the amount of the selected item by 1.
    /// </summary>
    /// <param name="SizeField"></param>
    /// <param name="SelectionField"></param>
    /// <param name="FieldNo"></param>
    /// <returns></returns>
    local procedure IncreaseSelection(SizeField: Code[10]; var SelectionField: Integer; FieldNo: Integer): Boolean
    var
        BETFNGenericMatrix: Record "BET FN Generic Matrix";
        Str: Text;
        FieldAsInt: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSetIncreaseSelection(Rec, IsHandled);
        if IsHandled then
            exit;

        Str := Format(SizeField);
        Evaluate(FieldAsInt, Str);

        if (Rec."Line Type" = Rec."Line Type"::Inventory) or (Rec."Line Type" = Rec."Line Type"::Availability) then begin
            if (FieldAsInt > 0) and ((SelectionField + 1) <= FieldAsInt) then begin
                SelectionField := SelectionField + 1;
                SaveSelectionInRecord(1, FieldNo);
                exit(true);
            end;
        end;
        exit(false);
    end;

    /// <summary>
    /// Decrease the amount of the selected item by 1.
    /// </summary>
    /// <param name="SelectionField"></param>
    /// <param name="FieldNo"></param>
    /// <returns></returns>
    local procedure DecreaseSelection(var SelectionField: Integer; FieldNo: Integer): Boolean
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSetDecreaseSelection(Rec, IsHandled);
        if IsHandled then
            exit;

        if (Rec."Line Type" = Rec."Line Type"::Inventory) or (Rec."Line Type" = Rec."Line Type"::Availability) then begin
            if ((SelectionField - 1) >= 0) then begin
                SelectionField := SelectionField - 1;
                SaveSelectionInRecord(-1, FieldNo);
                exit(true);
            end;
        end;
        exit(false);
    end;

    /// <summary>
    /// Saves the selection of items from the matrix in an record.
    /// </summary>
    /// <param name="Amount">The amount of the selection.</param>
    /// <param name="FieldNo">The field number of the selected size.</param>
    local procedure SaveSelectionInRecord(Amount: Integer; FieldNo: Integer)
    var
        TempBETFNGenericMatrix: Record "BET FN Generic Matrix" temporary;
        TempBETFNGenericMatrixRecCopy: Record "BET FN Generic Matrix" temporary;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        EntryNo: Integer;
        NextLineNo: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSaveSelectionInRecord(Rec, Amount, FieldNo, IsHandled);
        if IsHandled then
            exit;

        TempBETFNGenericMatrixRecCopy.Copy(Rec);
        // Set all needed infos in one Record
        TempBETFNGenericMatrix."Location Code" := Rec."Location Code";
        TempBETFNGenericMatrix.Colour := Rec.Colour;

        if Rec.Get(Rec."Size Line No.") then begin // get the Size Line for other infos 
            TempBETFNGenericMatrix."Size Run" := Rec."Size Run";
            TempBETFNGenericMatrix."Item No." := Rec."Item No.";
            TempBETFNGenericMatrix."Item Description" := Rec."Item Description";
            RecRef.GetTable(Rec);
            if RecRef.FieldExist(FieldNo) then begin
                FieldRef := RecRef.Field(FieldNo);
                TempBETFNGenericMatrix."Field 1" := FieldRef.Value(); // the size
            end;
        end;
        Rec := TempBETFNGenericMatrixRecCopy;

        // Check if we have this line. If not, create it
        TempBETFNGenericMatrixSaveSelection.Reset();
        TempBETFNGenericMatrixSaveSelection.SetRange("Item No.", TempBETFNGenericMatrix."Item No.");
        TempBETFNGenericMatrixSaveSelection.SetRange("Size Run", TempBETFNGenericMatrix."Size Run");
        TempBETFNGenericMatrixSaveSelection.SetRange(Colour, TempBETFNGenericMatrix.Colour);
        TempBETFNGenericMatrixSaveSelection.SetRange("Field 1", TempBETFNGenericMatrix."Field 1");
        TempBETFNGenericMatrixSaveSelection.SetRange("Location Code", TempBETFNGenericMatrix."Location Code");

        if not TempBETFNGenericMatrixSaveSelection.FindSet() then begin
            TempBETFNGenericMatrixSaveSelection.Reset();
            if TempBETFNGenericMatrixSaveSelection.FindLast() then
                NextLineNo := TempBETFNGenericMatrixSaveSelection."Entry No." + 10000
            else
                NextLineNo := 10000;
            TempBETFNGenericMatrixSaveSelection.Init();
            TempBETFNGenericMatrixSaveSelection."Entry No." := NextLineNo;

            TempBETFNGenericMatrixSaveSelection."Item No." := TempBETFNGenericMatrix."Item No.";
            TempBETFNGenericMatrixSaveSelection."Item Description" := TempBETFNGenericMatrix."Item Description";
            TempBETFNGenericMatrixSaveSelection."Size Run" := TempBETFNGenericMatrix."Size Run";
            TempBETFNGenericMatrixSaveSelection.Colour := TempBETFNGenericMatrix.Colour;
            TempBETFNGenericMatrixSaveSelection."Field 1" := TempBETFNGenericMatrix."Field 1";
            TempBETFNGenericMatrixSaveSelection."Location Code" := TempBETFNGenericMatrix."Location Code";
            TempBETFNGenericMatrixSaveSelection.Insert();
        end;
        // ... and set the quantity
        TempBETFNGenericMatrixSaveSelection."Total Quantity" := TempBETFNGenericMatrixSaveSelection."Total Quantity" + Amount;
        TempBETFNGenericMatrixSaveSelection.Modify();
    end;

    /// <summary>
    /// Insert the Records from BETFNGenericMatrixSaveSelection in the item request lines.
    /// </summary>
    /// <param name="DocumentNo"></param>
    procedure InsertSelectionInItemRequest(DocumentNo: Code[20])
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        ItemRequestHeader: Record "BET FN Item Request Header";
        NothingSelectErr: Label 'No items selected to insert in Item Request. Please select items first.';
        NextLineNo: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeInsertSelectionInItemRequest(DocumentNo, Rec, IsHandled);
        if IsHandled then
            exit;

        if DocumentNo = '' then begin
            ItemRequestHeader.Init();
            ItemRequestHeader.Validate("No.");
            ItemRequestHeader.Insert(true);
        end;

        TempBETFNGenericMatrixSaveSelection.SetFilter("Total Quantity", '= %1', 0);
        TempBETFNGenericMatrixSaveSelection.DeleteAll();
        TempBETFNGenericMatrixSaveSelection.Reset();

        if TempBETFNGenericMatrixSaveSelection.IsEmpty then
            Error(NothingSelectErr);

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", DocumentNo);
        if BETFNItemRequestLine.FindLast() then
            NextLineNo := BETFNItemRequestLine."Line No." + 10000
        else
            NextLineNo := 10000;

        // Check if we have this line. If not, create it
        if TempBETFNGenericMatrixSaveSelection.FindSet() then
            repeat
                BETFNItemRequestLine.Reset();
                BETFNItemRequestLine.SetRange("Document No.", DocumentNo);
                BETFNItemRequestLine.SetRange("Item No.", TempBETFNGenericMatrixSaveSelection."Item No.");
                BETFNItemRequestLine.SetRange("Size Run", TempBETFNGenericMatrixSaveSelection."Size Run");
                BETFNItemRequestLine.SetRange(Colour, TempBETFNGenericMatrixSaveSelection.Colour);
                BETFNItemRequestLine.SetRange(Size, TempBETFNGenericMatrixSaveSelection."Field 1");
                BETFNItemRequestLine.SetRange("Transfer-from Code", TempBETFNGenericMatrixSaveSelection."Location Code");

                if not BETFNItemRequestLine.FindSet() then begin
                    BETFNItemRequestLine.Init();
                    BETFNItemRequestLine."Document No." := DocumentNo;
                    BETFNItemRequestLine."Line No." := NextLineNo;
                    BETFNItemRequestLine.Validate("Item No.", TempBETFNGenericMatrixSaveSelection."Item No.");
                    BETFNItemRequestLine.Description := TempBETFNGenericMatrixSaveSelection."Item Description";
                    BETFNItemRequestLine.Insert();
                    BETFNItemRequestLine.Validate("Size Run", TempBETFNGenericMatrixSaveSelection."Size Run");
                    BETFNItemRequestLine.Validate(Colour, TempBETFNGenericMatrixSaveSelection.Colour);
                    BETFNItemRequestLine.Validate(Size, TempBETFNGenericMatrixSaveSelection."Field 1");
                    BETFNItemRequestLine.Validate("Transfer-from Code", TempBETFNGenericMatrixSaveSelection."Location Code");
                    BETFNItemRequestLine.Modify();
                    NextLineNo := NextLineNo + 10000;
                end;
                // ... and (re)set the new quantity
                BETFNItemRequestLine.Validate(Quantity, BETFNItemRequestLine.Quantity + TempBETFNGenericMatrixSaveSelection."Total Quantity");
                BETFNItemRequestLine.Modify();
            until TempBETFNGenericMatrixSaveSelection.Next() = 0;

        // Delete all lines with 0 quantity
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", DocumentNo);
        BETFNItemRequestLine.SetFilter(Quantity, '= %1', 0);
        BETFNItemRequestLine.DeleteAll();
    end;

    /// <summary>
    /// Set the item request lines of a given document in the matrix to show the quantity of the selected items.
    /// </summary>
    /// <param name="DocumentNo">The given document.</param>
    procedure InsertSelectionInMatrix(DocumentNo: Code[20])
    var
        ItemRequestLine: Record "BET FN Item Request Line";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        SizeRunMatch: Code[10];
        SizeMatch: Code[10];
        ItemNoMatch: Code[20];
        SizeFieldNo: Integer;
        i: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeInsertSelectionInMatrix(DocumentNo, Rec, IsHandled);
        if IsHandled then
            exit;

        ItemRequestLine.Reset();
        ItemRequestLine.SetRange("Document No.", DocumentNo);
        ItemRequestLine.SetFilter(Quantity, '> %1', 0);
        if ItemRequestLine.FindSet() then
            repeat
                if Rec.FindSet() then
                    repeat
                        if (ItemRequestLine."Size Run" = Rec."Size Run") and (Rec."Size Run" <> '')
                        and (ItemRequestLine."Item No." = Rec."Item No.") and (Rec."Item No." <> '') then begin
                            SizeRunMatch := Rec."Size Run";
                            ItemNoMatch := Rec."Item No.";

                            // Get Size and save FieldNo to insert selection amount in matrix
                            RecRef.GetTable(Rec);
                            for i := 1001 to 1040 do begin
                                if RecRef.FieldExist(i) then begin
                                    FieldRef := RecRef.Field(i);
                                    SizeMatch := FieldRef.Value();
                                    if SizeMatch = ItemRequestLine.Size then begin
                                        SizeFieldNo := i;
                                        i := 1040; // Break loop
                                    end;
                                end;
                            end;
                            RecRef.Close();
                        end;
                        if (SizeRunMatch <> '') and (ItemNoMatch <> '') and (SizeMatch <> '') then begin
                            if (ItemRequestLine.Colour = Rec.Colour) and (ItemRequestLine."Transfer-from Code" = Rec."Location Code") then begin
                                // Set selection amount in the right field
                                RecRef.GetTable(Rec);
                                FieldRef := RecRef.Field(SizeFieldNo + 1000);
                                FieldRef.Value(ItemRequestLine.Quantity);
                                RecRef.Modify();
                                RecRef.SetTable(Rec);

                                SizeRunMatch := '';
                                ItemNoMatch := '';
                                SizeFieldNo := 0;
                                SizeMatch := '';
                            end;
                        end;
                    until Rec.Next() = 0;
            until ItemRequestLine.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetSizeStyle(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetEditable(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetSizeCaption(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetIncreaseSelection(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetDecreaseSelection(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSelectionInMatrix(DocumentNo: Code[20]; var BETFNGenericMatrix: Record "BET FN Generic Matrix"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSelectionInItemRequest(DocumentNo: Code[20]; var BETFNGenericMatrix: Record "BET FN Generic Matrix"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetMasterDataStyle(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSaveSelectionInRecord(var BETFNGenericMatrix: Record "BET FN Generic Matrix"; Amount: Integer; FieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
}