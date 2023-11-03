/// <summary>
/// [bi-test-tool]
/// Modules: 
/// </summary>
page 5407618 "BET FN BI Test Tool"
{

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'BI Test Tool';
    PageType = Card;
    SourceTable = "BET FN BI Test Tool Parameter";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.';
                    Caption = 'Start Date';
                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckStartDate(Rec."Start Date");
                    end;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.';
                    Caption = 'End Date';
                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckEndDate(Rec."Start Date", Rec."End Date");
                    end;
                }
                field("Item Filter"; Rec."Item Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Filter field.';
                    Caption = 'Item Filter';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList: Page "Item List";
                    begin
                        ItemList.LookupMode(true);
                        if ItemList.RunModal() = Action::LookupOK then begin
                            //Text := ItemList.GetSelectionFilter();
                            Text := DelChr(ItemList.GetSelectionFilter(), '=', Format(Apostrophe));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckItemFilter(Rec."Item Filter");
                    end;
                }
                field("Location Filter"; Rec."Location Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Location Filter field.';
                    Caption = 'Location Filter';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList: Page "Location List";
                    begin
                        LocationList.LookupMode(true);
                        if LocationList.RunModal() = Action::LookupOK then begin
                            Text := DelChr(LocationList.GetSelectionFilter(), '=', Format(Apostrophe));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckLocationFilter(Rec."Location Filter");
                    end;
                }
                field("Brand Filter"; Rec."Brand Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Brand Filter field.';
                    Caption = 'Brand Filter';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNBrandsList: Page "BET FN Brands List";
                    begin
                        BETFNBrandsList.LookupMode(true);
                        if BETFNBrandsList.RunModal() = Action::LookupOK then begin
                            Text := DelChr(BETFNBrandsList.GetSelectionFilter(), '=', Format(Apostrophe));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckBrandFilter(Rec."Brand Filter");
                    end;
                }
                field("Season Filter"; Rec."Season Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Season Filter field.';
                    Caption = 'Season Filter';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNSeason: Page "BET FN Season";
                    begin
                        BETFNSeason.LookupMode(true);
                        if BETFNSeason.RunModal() = Action::LookupOK then begin
                            Text := DelChr(BETFNSeason.GetSelectionFilter_FN(), '=', Format(Apostrophe));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckSeasonFilter(Rec."Season Filter");
                    end;
                }
                field("Item Category Filter"; Rec."Item Category Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Category Filter field.';
                    Caption = 'Item Category Filter';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCategories: Page "Item Categories";
                    begin
                        ItemCategories.LookupMode(true);
                        if ItemCategories.RunModal() = Action::LookupOK then begin
                            Text := DelChr(ItemCategories.GetSelectionFilter(), '=', Format(Apostrophe));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckItemCategoryFilter(Rec."Item Category Filter");
                    end;
                }
                field("Main Waregroup Filter"; Rec."Main Waregroup Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Main Waregroup Filter field.';
                    Caption = 'Main Waregroup Filter';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNMainWaregroup: Page "BET FN Main Waregroup";
                    begin
                        BETFNMainWaregroup.LookupMode(true);
                        if BETFNMainWaregroup.RunModal() = Action::LookupOK then begin
                            Text := DelChr(BETFNMainWaregroup.GetSelectionFilter(), '=', Format(Apostrophe));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckMainWaregroupFilter(Rec."Main Waregroup Filter");
                    end;
                }
                field("Division Filter"; Rec."Division Filter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Division Filter field.';
                    Caption = 'Division Filter';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNDivision: Page "BET FN Division";
                    begin
                        BETFNDivision.LookupMode(true);
                        if BETFNDivision.RunModal() = Action::LookupOK then begin
                            Text := DelChr(BETFNDivision.GetSelectionFilter(), '=', Format(Apostrophe));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(BETFNOLAPMgt);
                        BETFNOLAPMgt.CheckDivisionFilter(Rec."Division Filter");
                    end;
                }
            }
            part(Control5079217; "BET FN BI Test Tool ListPart")
            {
                ApplicationArea = All;
                SubPageLink = "Request ID" = field("Request ID");
                Caption = 'BET FN BI Test Tool ListPart';
            }
            part(Control5079221; "BET FN BI Test Tool CardPart")
            {
                ApplicationArea = All;
                Provider = Control5079217;
                SubPageLink = "Rec ID" = field("Rec ID"),
                              "Request ID" = field("Request ID");
                Caption = 'BET FN BI Test Tool CardPart';
            }
            part(Control5079222; "BET FN BI Test Tool CardPart 2")
            {
                ApplicationArea = All;
                Provider = Control5079217;
                SubPageLink = "Rec ID" = field("Rec ID"),
                              "Request ID" = field("Request ID");
                Caption = 'BET FN BI Test Tool CardPart 2';
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Start Comparison")
            {
                ApplicationArea = All;
                Caption = 'Start Comparison';
                Image = Start;
                ToolTip = 'Executes the Start Comparison action.';

                trigger OnAction()
                var
                    BETFNBITestToolResults: Record "BET FN BI Test Tool Results";
                begin
                    BETFNOLAPMgt.StartComparison(Rec, BETFNBITestToolResults);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Start Comparison_Promoted"; "Start Comparison")
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        Apostrophe := 39;
    end;

    var
        BETFNOLAPMgt: Codeunit "BET FN OLAP Mgt";
        Apostrophe: Char;
}

