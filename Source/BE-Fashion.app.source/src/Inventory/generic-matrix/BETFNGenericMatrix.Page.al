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
    Extensible = true;
    Permissions = tabledata "BET FN Generic Matrix" = rmid,
                      tabledata "BET FN Item Request Header" = ri,
                      tabledata "BET FN Item Request Line" = rmid;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                FreezeColumn = "Total Quantity";
                ShowCaption = false;

                field("Line Type"; Rec."Line Type")
                {
                    Editable = false;
                    Style = Standard;
                    Width = 15;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Editable = false;
                    StyleExpr = MasterDataStyleTxt;
                    Width = 15;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                    Style = StandardAccent;
                    Width = 6;
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    Editable = false;
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    StyleExpr = MasterDataStyleTxt;
                    Width = 9;
                }
                field("Field 1"; Rec."Field 1")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    Visible = isVisibleField01;
                    CaptionClass = this.SizeCaptionArray[1];
                    Width = 5;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 1", Rec."Selection of F01", Rec.FieldNo("Field 1"));
                    end;
                }
                field("Selection of F01"; Rec."Selection of F01")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[1];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField01;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F01", Rec.FieldNo("Field 1"));
                    end;
                }
                field("Field 2"; Rec."Field 2")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[2];
                    Width = 5;
                    Visible = isVisibleField02;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 2", Rec."Selection of F02", Rec.FieldNo("Field 2"));
                    end;
                }
                field("Selection of F02"; Rec."Selection of F02")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[2];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField02;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F02", Rec.FieldNo("Field 2"));
                    end;
                }
                field("Field 3"; Rec."Field 3")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[3];
                    Width = 5;
                    Visible = isVisibleField03;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 3", Rec."Selection of F03", Rec.FieldNo("Field 3"));
                    end;
                }
                field("Selection of F03"; Rec."Selection of F03")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[3];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField03;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F03", Rec.FieldNo("Field 3"));
                    end;
                }
                field("Field 4"; Rec."Field 4")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[4];
                    Width = 5;
                    Visible = isVisibleField04;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 4", Rec."Selection of F04", Rec.FieldNo("Field 4"));
                    end;
                }
                field("Selection of F04"; Rec."Selection of F04")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[4];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField04;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F04", Rec.FieldNo("Field 4"));
                    end;
                }
                field("Field 5"; Rec."Field 5")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[5];
                    Width = 5;
                    Visible = isVisibleField05;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 5", Rec."Selection of F05", Rec.FieldNo("Field 5"));
                    end;
                }
                field("Selection of F05"; Rec."Selection of F05")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[5];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField05;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F05", Rec.FieldNo("Field 5"));
                    end;
                }
                field("Field 6"; Rec."Field 6")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[6];
                    Width = 5;
                    Visible = isVisibleField06;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 6", Rec."Selection of F06", Rec.FieldNo("Field 6"));
                    end;
                }
                field("Selection of F06"; Rec."Selection of F06")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[6];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField06;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F06", Rec.FieldNo("Field 6"));
                    end;
                }
                field("Field 7"; Rec."Field 7")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[7];
                    Width = 5;
                    Visible = isVisibleField07;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 7", Rec."Selection of F07", Rec.FieldNo("Field 7"));
                    end;
                }
                field("Selection of F07"; Rec."Selection of F07")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[7];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField07;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F07", Rec.FieldNo("Field 7"));
                    end;
                }
                field("Field 8"; Rec."Field 8")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[8];
                    Width = 5;
                    Visible = isVisibleField08;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 8", Rec."Selection of F08", Rec.FieldNo("Field 8"));
                    end;
                }
                field("Selection of F08"; Rec."Selection of F08")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[8];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField08;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F08", Rec.FieldNo("Field 8"));
                    end;
                }
                field("Field 9"; Rec."Field 9")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[9];
                    Width = 5;
                    Visible = isVisibleField09;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 9", Rec."Selection of F09", Rec.FieldNo("Field 9"));
                    end;
                }
                field("Selection of F09"; Rec."Selection of F09")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[9];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField09;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F09", Rec.FieldNo("Field 9"));
                    end;
                }
                field("Field 10"; Rec."Field 10")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[10];
                    Width = 5;
                    Visible = isVisibleField10;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 10", Rec."Selection of F10", Rec.FieldNo("Field 10"));
                    end;
                }
                field("Selection of F10"; Rec."Selection of F10")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[10];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField10;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F10", Rec.FieldNo("Field 10"));
                    end;
                }
                field("Field 11"; Rec."Field 11")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[11];
                    Width = 5;
                    Visible = isVisibleField11;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 11", Rec."Selection of F11", Rec.FieldNo("Field 11"));
                    end;
                }
                field("Selection of F11"; Rec."Selection of F11")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[11];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField11;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F11", Rec.FieldNo("Field 11"));
                    end;
                }
                field("Field 12"; Rec."Field 12")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[12];
                    Width = 5;
                    Visible = isVisibleField12;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 12", Rec."Selection of F12", Rec.FieldNo("Field 12"));
                    end;
                }
                field("Selection of F12"; Rec."Selection of F12")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[12];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField12;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F12", Rec.FieldNo("Field 12"));
                    end;
                }
                field("Field 13"; Rec."Field 13")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[13];
                    Width = 5;
                    Visible = isVisibleField13;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 13", Rec."Selection of F13", Rec.FieldNo("Field 13"));
                    end;
                }
                field("Selection of F13"; Rec."Selection of F13")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[13];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField13;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F13", Rec.FieldNo("Field 13"));
                    end;
                }
                field("Field 14"; Rec."Field 14")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[14];
                    Width = 5;
                    Visible = isVisibleField14;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 14", Rec."Selection of F14", Rec.FieldNo("Field 14"));
                    end;
                }
                field("Selection of F14"; Rec."Selection of F14")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[14];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField14;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F14", Rec.FieldNo("Field 14"));
                    end;
                }
                field("Field 15"; Rec."Field 15")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[15];
                    Width = 5;
                    Visible = isVisibleField15;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 15", Rec."Selection of F15", Rec.FieldNo("Field 15"));
                    end;
                }
                field("Selection of F15"; Rec."Selection of F15")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[15];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField15;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F15", Rec.FieldNo("Field 15"));
                    end;
                }
                field("Field 16"; Rec."Field 16")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[16];
                    Width = 5;
                    Visible = isVisibleField16;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 16", Rec."Selection of F16", Rec.FieldNo("Field 16"));
                    end;
                }
                field("Selection of F16"; Rec."Selection of F16")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[16];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField16;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F16", Rec.FieldNo("Field 16"));
                    end;
                }
                field("Field 17"; Rec."Field 17")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[17];
                    Width = 5;
                    Visible = isVisibleField17;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 17", Rec."Selection of F17", Rec.FieldNo("Field 17"));
                    end;
                }
                field("Selection of F17"; Rec."Selection of F17")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[17];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField17;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F17", Rec.FieldNo("Field 17"));
                    end;
                }
                field("Field 18"; Rec."Field 18")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[18];
                    Width = 5;
                    Visible = isVisibleField18;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 18", Rec."Selection of F18", Rec.FieldNo("Field 18"));
                    end;
                }
                field("Selection of F18"; Rec."Selection of F18")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[18];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField18;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F18", Rec.FieldNo("Field 18"));
                    end;
                }
                field("Field 19"; Rec."Field 19")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[19];
                    Width = 5;
                    Visible = isVisibleField19;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 19", Rec."Selection of F19", Rec.FieldNo("Field 19"));
                    end;
                }
                field("Selection of F19"; Rec."Selection of F19")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[19];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField19;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F19", Rec.FieldNo("Field 19"));
                    end;
                }
                field("Field 20"; Rec."Field 20")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[20];
                    Width = 5;
                    Visible = isVisibleField20;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 20", Rec."Selection of F20", Rec.FieldNo("Field 20"));
                    end;
                }
                field("Selection of F20"; Rec."Selection of F20")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[20];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField20;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F20", Rec.FieldNo("Field 20"));
                    end;
                }
                field("Field 21"; Rec."Field 21")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[21];
                    Width = 5;
                    Visible = isVisibleField21;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 21", Rec."Selection of F21", Rec.FieldNo("Field 21"));
                    end;
                }
                field("Selection of F21"; Rec."Selection of F21")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[21];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField21;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F21", Rec.FieldNo("Field 21"));
                    end;
                }
                field("Field 22"; Rec."Field 22")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[22];
                    Width = 5;
                    Visible = isVisibleField22;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 22", Rec."Selection of F22", Rec.FieldNo("Field 22"));
                    end;
                }
                field("Selection of F22"; Rec."Selection of F22")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[22];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField22;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F22", Rec.FieldNo("Field 22"));
                    end;
                }
                field("Field 23"; Rec."Field 23")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[23];
                    Width = 5;
                    Visible = isVisibleField23;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 23", Rec."Selection of F23", Rec.FieldNo("Field 23"));
                    end;
                }
                field("Selection of F23"; Rec."Selection of F23")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[23];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField23;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F23", Rec.FieldNo("Field 23"));
                    end;
                }
                field("Field 24"; Rec."Field 24")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[24];
                    Width = 5;
                    Visible = isVisibleField24;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 24", Rec."Selection of F24", Rec.FieldNo("Field 24"));
                    end;
                }
                field("Selection of F24"; Rec."Selection of F24")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[24];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField24;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F24", Rec.FieldNo("Field 24"));
                    end;
                }
                field("Field 25"; Rec."Field 25")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[25];
                    Width = 5;
                    Visible = isVisibleField25;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 25", Rec."Selection of F25", Rec.FieldNo("Field 25"));
                    end;
                }
                field("Selection of F25"; Rec."Selection of F25")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[25];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField25;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F25", Rec.FieldNo("Field 25"));
                    end;
                }
                field("Field 26"; Rec."Field 26")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[26];
                    Width = 5;
                    Visible = isVisibleField26;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 26", Rec."Selection of F26", Rec.FieldNo("Field 26"));
                    end;
                }
                field("Selection of F26"; Rec."Selection of F26")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[26];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField26;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F26", Rec.FieldNo("Field 26"));
                    end;
                }
                field("Field 27"; Rec."Field 27")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[27];
                    Width = 5;
                    Visible = isVisibleField27;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 27", Rec."Selection of F27", Rec.FieldNo("Field 27"));
                    end;
                }
                field("Selection of F27"; Rec."Selection of F27")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[27];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField27;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F27", Rec.FieldNo("Field 27"));
                    end;
                }
                field("Field 28"; Rec."Field 28")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[28];
                    Width = 5;
                    Visible = isVisibleField28;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 28", Rec."Selection of F28", Rec.FieldNo("Field 28"));
                    end;
                }
                field("Selection of F28"; Rec."Selection of F28")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[28];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField28;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F28", Rec.FieldNo("Field 28"));
                    end;
                }
                field("Field 29"; Rec."Field 29")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[29];
                    Width = 5;
                    Visible = isVisibleField29;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 29", Rec."Selection of F29", Rec.FieldNo("Field 29"));
                    end;
                }
                field("Selection of F29"; Rec."Selection of F29")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[29];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField29;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F29", Rec.FieldNo("Field 29"));
                    end;
                }
                field("Field 30"; Rec."Field 30")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[30];
                    Width = 5;
                    Visible = isVisibleField30;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 30", Rec."Selection of F30", Rec.FieldNo("Field 30"));
                    end;
                }
                field("Selection of F30"; Rec."Selection of F30")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[30];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField30;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F30", Rec.FieldNo("Field 30"));
                    end;
                }
                field("Field 31"; Rec."Field 31")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[31];
                    Width = 5;
                    Visible = isVisibleField31;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 31", Rec."Selection of F31", Rec.FieldNo("Field 31"));
                    end;
                }
                field("Selection of F31"; Rec."Selection of F31")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[31];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField31;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F31", Rec.FieldNo("Field 31"));
                    end;
                }
                field("Field 32"; Rec."Field 32")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[32];
                    Width = 5;
                    Visible = isVisibleField32;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 32", Rec."Selection of F32", Rec.FieldNo("Field 32"));
                    end;
                }
                field("Selection of F32"; Rec."Selection of F32")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[32];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField32;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F32", Rec.FieldNo("Field 32"));
                    end;
                }
                field("Field 33"; Rec."Field 33")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[33];
                    Width = 5;
                    Visible = isVisibleField33;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 33", Rec."Selection of F33", Rec.FieldNo("Field 33"));
                    end;
                }
                field("Selection of F33"; Rec."Selection of F33")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[33];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField33;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F33", Rec.FieldNo("Field 33"));
                    end;
                }
                field("Field 34"; Rec."Field 34")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[34];
                    Width = 5;
                    Visible = isVisibleField34;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 34", Rec."Selection of F34", Rec.FieldNo("Field 34"));
                    end;
                }
                field("Selection of F34"; Rec."Selection of F34")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[34];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField34;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F34", Rec.FieldNo("Field 34"));
                    end;
                }
                field("Field 35"; Rec."Field 35")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[35];
                    Width = 5;
                    Visible = isVisibleField35;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 35", Rec."Selection of F35", Rec.FieldNo("Field 35"));
                    end;
                }
                field("Selection of F35"; Rec."Selection of F35")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[35];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField35;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F35", Rec.FieldNo("Field 35"));
                    end;
                }
                field("Field 36"; Rec."Field 36")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[36];
                    Width = 5;
                    Visible = isVisibleField36;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 36", Rec."Selection of F36", Rec.FieldNo("Field 36"));
                    end;
                }
                field("Selection of F36"; Rec."Selection of F36")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[36];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField36;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F36", Rec.FieldNo("Field 36"));
                    end;
                }
                field("Field 37"; Rec."Field 37")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[37];
                    Width = 5;
                    Visible = isVisibleField37;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 37", Rec."Selection of F37", Rec.FieldNo("Field 37"));
                    end;
                }
                field("Selection of F37"; Rec."Selection of F37")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[37];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField37;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F37", Rec.FieldNo("Field 37"));
                    end;
                }
                field("Field 38"; Rec."Field 38")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[38];
                    Width = 5;
                    Visible = isVisibleField38;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 38", Rec."Selection of F38", Rec.FieldNo("Field 38"));
                    end;
                }
                field("Selection of F38"; Rec."Selection of F38")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[38];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField38;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F38", Rec.FieldNo("Field 38"));
                    end;
                }
                field("Field 39"; Rec."Field 39")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[39];
                    Width = 5;
                    Visible = isVisibleField39;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 39", Rec."Selection of F39", Rec.FieldNo("Field 39"));

                    end;
                }
                field("Selection of F39"; Rec."Selection of F39")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[39];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField39;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F39", Rec.FieldNo("Field 39"));
                    end;
                }
                field("Field 40"; Rec."Field 40")
                {
                    Editable = IsEditable;
                    StyleExpr = StyleTxt;
                    CaptionClass = this.SizeCaptionArray[40];
                    Width = 5;
                    Visible = isVisibleField40;

                    trigger OnAssistEdit()
                    begin
                        this.IncreaseSelection(Rec."Field 40", Rec."Selection of F40", Rec.FieldNo("Field 40"));
                    end;
                }
                field("Selection of F40"; Rec."Selection of F40")
                {
                    Editable = false;
                    BlankZero = true;
                    CaptionClass = this.SizeSelectionCaptionArray[40];
                    Style = Favorable;
                    Width = 5;
                    Visible = isVisibleField40;
                    trigger OnAssistEdit()
                    begin
                        this.DecreaseSelection(Rec."Selection of F40", Rec.FieldNo("Field 40"));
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
            this.SetSizeCaption(TempBETFNGenericMatrix);
    end;

    trigger OnAfterGetRecord()
    begin
        Clear(this.SizeCaptionArray);
        Clear(this.SizeSelectionCaptionArray);
        this.MasterDataStyleTxt := this.SetMasterDataStyle();
        this.StyleTxt := this.SetSizeStyle();
        this.IsEditable := this.SetEditable();
    end;

    var
        TempBETFNGenericMatrixSaveSelection: Record "BET FN Generic Matrix" temporary;
        IsEditable: Boolean;

        isVisibleField01: Boolean;
        isVisibleField02: Boolean;
        isVisibleField03: Boolean;
        isVisibleField04: Boolean;
        isVisibleField05: Boolean;
        isVisibleField06: Boolean;
        isVisibleField07: Boolean;
        isVisibleField08: Boolean;
        isVisibleField09: Boolean;
        isVisibleField10: Boolean;
        isVisibleField11: Boolean;
        isVisibleField12: Boolean;
        isVisibleField13: Boolean;
        isVisibleField14: Boolean;
        isVisibleField15: Boolean;
        isVisibleField16: Boolean;
        isVisibleField17: Boolean;
        isVisibleField18: Boolean;
        isVisibleField19: Boolean;
        isVisibleField20: Boolean;
        isVisibleField21: Boolean;
        isVisibleField22: Boolean;
        isVisibleField23: Boolean;
        isVisibleField24: Boolean;
        isVisibleField25: Boolean;
        isVisibleField26: Boolean;
        isVisibleField27: Boolean;
        isVisibleField28: Boolean;
        isVisibleField29: Boolean;
        isVisibleField30: Boolean;
        isVisibleField31: Boolean;
        isVisibleField32: Boolean;
        isVisibleField33: Boolean;
        isVisibleField34: Boolean;
        isVisibleField35: Boolean;
        isVisibleField36: Boolean;
        isVisibleField37: Boolean;
        isVisibleField38: Boolean;
        isVisibleField39: Boolean;
        isVisibleField40: Boolean;
        MasterDataStyleTxt: Text;
        StyleTxt: Text;
        SizeCaptionArray: array[40] of Text[50];
        SizeSelectionCaptionArray: array[40] of Text[50];

    /// <summary>
    /// DisplaySizes.
    /// </summary>
    /// <param name="NoOfSizes">Integer.</param>
    procedure DisplaySizes(NoOfSizes: Integer)
    begin
        this.isVisibleField01 := NoOfSizes > 0;
        this.isVisibleField02 := NoOfSizes > 1;
        this.isVisibleField03 := NoOfSizes > 2;
        this.isVisibleField04 := NoOfSizes > 3;
        this.isVisibleField05 := NoOfSizes > 4;
        this.isVisibleField06 := NoOfSizes > 5;
        this.isVisibleField07 := NoOfSizes > 6;
        this.isVisibleField08 := NoOfSizes > 7;
        this.isVisibleField09 := NoOfSizes > 8;
        this.isVisibleField10 := NoOfSizes > 9;
        this.isVisibleField11 := NoOfSizes > 10;
        this.isVisibleField12 := NoOfSizes > 11;
        this.isVisibleField13 := NoOfSizes > 12;
        this.isVisibleField14 := NoOfSizes > 13;
        this.isVisibleField15 := NoOfSizes > 14;
        this.isVisibleField16 := NoOfSizes > 15;
        this.isVisibleField17 := NoOfSizes > 16;
        this.isVisibleField18 := NoOfSizes > 17;
        this.isVisibleField19 := NoOfSizes > 18;
        this.isVisibleField20 := NoOfSizes > 19;
        this.isVisibleField21 := NoOfSizes > 20;
        this.isVisibleField22 := NoOfSizes > 21;
        this.isVisibleField23 := NoOfSizes > 22;
        this.isVisibleField24 := NoOfSizes > 23;
        this.isVisibleField25 := NoOfSizes > 24;
        this.isVisibleField26 := NoOfSizes > 25;
        this.isVisibleField27 := NoOfSizes > 26;
        this.isVisibleField28 := NoOfSizes > 27;
        this.isVisibleField29 := NoOfSizes > 28;
        this.isVisibleField30 := NoOfSizes > 29;
        this.isVisibleField31 := NoOfSizes > 30;
        this.isVisibleField32 := NoOfSizes > 31;
        this.isVisibleField33 := NoOfSizes > 32;
        this.isVisibleField34 := NoOfSizes > 33;
        this.isVisibleField35 := NoOfSizes > 34;
        this.isVisibleField36 := NoOfSizes > 35;
        this.isVisibleField37 := NoOfSizes > 36;
        this.isVisibleField38 := NoOfSizes > 37;
        this.isVisibleField39 := NoOfSizes > 38;
        this.isVisibleField40 := NoOfSizes > 39;
    end;

    /// <summary>
    /// CreateMatrix.
    /// </summary>
    /// <param name="LocationGroupCode">Code[10].</param>
    /// <param name="ItemCode">Code[10].</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="Date">Date.</param>
    /// <param name="OwnLocation">Code[10].</param>
    [Obsolete('#31833. Pending removal - Replaced by function CreateMatrix', '24.1')]
    procedure CreateMatrix(LocationGroupCode: Code[10]; ItemCode: Code[10]; SizeRunCode: Code[10]; ColourCode: Code[35]; Date: Date; OwnLocation: Code[10])
    var
        BETFNGenericMatrixMgt: Codeunit "BET FN Generic Matrix Mgt";
        NoOfSizes: Integer;
    begin
        BETFNGenericMatrixMgt.SetRecordFilters(LocationGroupCode, ItemCode, SizeRunCode, ColourCode, Date, OwnLocation);
        NoOfSizes := BETFNGenericMatrixMgt.CreateMatrix(Rec);
        this.DisplaySizes(NoOfSizes);
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="LocationGroupCode">Necessary</param>
    /// <param name="ItemCode">Necessary</param>
    /// <param name="SizeRunCode">Optional</param>
    /// <param name="ColourCode">Optional</param>
    /// <param name="Date">Optional, default Workdate</param>
    /// <param name="OwnLocation">Code[10].</param>
    procedure CallCreateMatrix(LocationGroupCode: Code[10]; ItemCode: Code[20]; SizeRunCode: Code[10]; ColourCode: Code[35]; Date: Date; OwnLocation: Code[10])
    var
        BETFNGenericMatrixMgt: Codeunit "BET FN Generic Matrix Mgt";
        NoOfSizes: Integer;
    begin
        BETFNGenericMatrixMgt.SetRecordFilters(LocationGroupCode, ItemCode, SizeRunCode, ColourCode, Date, OwnLocation);
        NoOfSizes := BETFNGenericMatrixMgt.CreateMatrix(Rec);
        this.DisplaySizes(NoOfSizes);
    end;

    local procedure SetSizeStyle(): Text
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeSetSizeStyle(Rec, IsHandled);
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
        this.OnBeforeSetMasterDataStyle(Rec, IsHandled);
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
        this.OnBeforeSetEditable(Rec, IsHandled);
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
        IsHandled: Boolean;
        I: Integer;
        SelectLbl: Label 'Select %1', Comment = '%1 is the value to select';
    begin
        IsHandled := false;
        this.OnBeforeSetSizeCaption(Rec, IsHandled);
        if IsHandled then
            exit;

        RecRef.GetTable(TempBETFNGenericMatrix);

        for I := 1 to 40 do
            if RecRef.FieldExist(I + 1000) then begin
                FieldRef := RecRef.Field(I + 1000);
                this.SizeCaptionArray[I] := FieldRef.Value();
                this.SizeSelectionCaptionArray[I] := StrSubstNo(SelectLbl, FieldRef.Value());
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
        IsHandled: Boolean;
        FieldAsInt: Integer;
        Str: Text;
    begin
        IsHandled := false;
        this.OnBeforeSetIncreaseSelection(Rec, IsHandled);
        if IsHandled then
            exit;

        Str := Format(SizeField);
        Evaluate(FieldAsInt, Str);

        if (Rec."Line Type" = Rec."Line Type"::Inventory) or (Rec."Line Type" = Rec."Line Type"::Availability) then
            if (FieldAsInt > 0) and ((SelectionField + 1) <= FieldAsInt) then begin
                SelectionField := SelectionField + 1;
                this.SaveSelectionInRecord(1, FieldNo);
                exit(true);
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
        this.OnBeforeSetDecreaseSelection(Rec, IsHandled);
        if IsHandled then
            exit;

        if (Rec."Line Type" = Rec."Line Type"::Inventory) or (Rec."Line Type" = Rec."Line Type"::Availability) then
            if ((SelectionField - 1) >= 0) then begin
                SelectionField := SelectionField - 1;
                this.SaveSelectionInRecord(-1, FieldNo);
                exit(true);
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
        IsHandled: Boolean;
        NextLineNo: Integer;
    begin
        IsHandled := false;
        this.OnBeforeSaveSelectionInRecord(Rec, Amount, FieldNo, IsHandled);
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
        this.TempBETFNGenericMatrixSaveSelection.Reset();
        this.TempBETFNGenericMatrixSaveSelection.SetRange("Item No.", TempBETFNGenericMatrix."Item No.");
        this.TempBETFNGenericMatrixSaveSelection.SetRange("Size Run", TempBETFNGenericMatrix."Size Run");
        this.TempBETFNGenericMatrixSaveSelection.SetRange(Colour, TempBETFNGenericMatrix.Colour);
        this.TempBETFNGenericMatrixSaveSelection.SetRange("Field 1", TempBETFNGenericMatrix."Field 1");
        this.TempBETFNGenericMatrixSaveSelection.SetRange("Location Code", TempBETFNGenericMatrix."Location Code");

        if not this.TempBETFNGenericMatrixSaveSelection.FindSet() then begin
            this.TempBETFNGenericMatrixSaveSelection.Reset();
            if this.TempBETFNGenericMatrixSaveSelection.FindLast() then
                NextLineNo := this.TempBETFNGenericMatrixSaveSelection."Entry No." + 10000
            else
                NextLineNo := 10000;
            this.TempBETFNGenericMatrixSaveSelection.Init();
            this.TempBETFNGenericMatrixSaveSelection."Entry No." := NextLineNo;

            this.TempBETFNGenericMatrixSaveSelection."Item No." := TempBETFNGenericMatrix."Item No.";
            this.TempBETFNGenericMatrixSaveSelection."Item Description" := TempBETFNGenericMatrix."Item Description";
            this.TempBETFNGenericMatrixSaveSelection."Size Run" := TempBETFNGenericMatrix."Size Run";
            this.TempBETFNGenericMatrixSaveSelection.Colour := TempBETFNGenericMatrix.Colour;
            this.TempBETFNGenericMatrixSaveSelection."Field 1" := TempBETFNGenericMatrix."Field 1";
            this.TempBETFNGenericMatrixSaveSelection."Location Code" := TempBETFNGenericMatrix."Location Code";
            this.TempBETFNGenericMatrixSaveSelection.Insert();
        end;
        this.TempBETFNGenericMatrixSaveSelection."Total Quantity" := this.TempBETFNGenericMatrixSaveSelection."Total Quantity" + Amount;
        this.TempBETFNGenericMatrixSaveSelection.Modify();
    end;

    /// <summary>
    /// Insert the Records from BETFNGenericMatrixSaveSelection in the item request lines.
    /// </summary>
    /// <param name="DocumentNo"></param>
    procedure InsertSelectionInItemRequest(DocumentNo: Code[20])
    var
        ItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        IsHandled: Boolean;
        NextLineNo: Integer;
        NothingSelectErr: Label 'No items selected to insert in Item Request. Please select items first.';
    begin
        IsHandled := false;
        this.OnBeforeInsertSelectionInItemRequest(DocumentNo, Rec, IsHandled);
        if IsHandled then
            exit;

        if DocumentNo = '' then begin
            ItemRequestHeader.Init();
            ItemRequestHeader.Validate("No.");
            ItemRequestHeader.Insert(true);
        end;

        this.TempBETFNGenericMatrixSaveSelection.SetFilter("Total Quantity", '= %1', 0);
        this.TempBETFNGenericMatrixSaveSelection.DeleteAll();
        this.TempBETFNGenericMatrixSaveSelection.Reset();

        if this.TempBETFNGenericMatrixSaveSelection.IsEmpty() then
            Error(NothingSelectErr);

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", DocumentNo);
        if BETFNItemRequestLine.FindLast() then
            NextLineNo := BETFNItemRequestLine."Line No." + 10000
        else
            NextLineNo := 10000;

        // Check if we have this line. If not, create it
        if this.TempBETFNGenericMatrixSaveSelection.FindSet() then
            repeat
                BETFNItemRequestLine.Reset();
                BETFNItemRequestLine.SetRange("Document No.", DocumentNo);
                BETFNItemRequestLine.SetRange("Item No.", this.TempBETFNGenericMatrixSaveSelection."Item No.");
                BETFNItemRequestLine.SetRange("Size Run", this.TempBETFNGenericMatrixSaveSelection."Size Run");
                BETFNItemRequestLine.SetRange(Colour, this.TempBETFNGenericMatrixSaveSelection.Colour);
                BETFNItemRequestLine.SetRange(Size, this.TempBETFNGenericMatrixSaveSelection."Field 1");
                BETFNItemRequestLine.SetRange("Transfer-from Code", this.TempBETFNGenericMatrixSaveSelection."Location Code");

                if not BETFNItemRequestLine.FindSet() then begin
                    BETFNItemRequestLine.Init();
                    BETFNItemRequestLine."Document No." := DocumentNo;
                    BETFNItemRequestLine."Line No." := NextLineNo;
                    BETFNItemRequestLine.Validate("Item No.", this.TempBETFNGenericMatrixSaveSelection."Item No.");
                    BETFNItemRequestLine.Description := this.TempBETFNGenericMatrixSaveSelection."Item Description";
                    BETFNItemRequestLine.Insert();
                    BETFNItemRequestLine.Validate("Size Run", this.TempBETFNGenericMatrixSaveSelection."Size Run");
                    BETFNItemRequestLine.Validate(Colour, this.TempBETFNGenericMatrixSaveSelection.Colour);
                    BETFNItemRequestLine.Validate(Size, this.TempBETFNGenericMatrixSaveSelection."Field 1");
                    BETFNItemRequestLine.Validate("Transfer-from Code", this.TempBETFNGenericMatrixSaveSelection."Location Code");
                    BETFNItemRequestLine.Modify();
                    NextLineNo := NextLineNo + 10000;
                end;
                BETFNItemRequestLine.Validate(Quantity, BETFNItemRequestLine.Quantity + this.TempBETFNGenericMatrixSaveSelection."Total Quantity");
                BETFNItemRequestLine.Modify();
            until this.TempBETFNGenericMatrixSaveSelection.Next() = 0;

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
        IsHandled: Boolean;
        SizeMatch: Code[10];
        SizeRunMatch: Code[10];
        ItemNoMatch: Code[20];
        i: Integer;
        SizeFieldNo: Integer;
    begin
        IsHandled := false;
        this.OnBeforeInsertSelectionInMatrix(DocumentNo, Rec, IsHandled);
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
                            for i := 1001 to 1040 do
                                if RecRef.FieldExist(i) then begin
                                    FieldRef := RecRef.Field(i);
                                    SizeMatch := FieldRef.Value();
                                    if SizeMatch = ItemRequestLine.Size then begin
                                        SizeFieldNo := i;
                                        i := 1040; // Break loop
                                    end;
                                end;
                            RecRef.Close();
                        end;
                        if (SizeRunMatch <> '') and (ItemNoMatch <> '') and (SizeMatch <> '') then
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