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
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckStartDate("Start Date");
                    end;
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckEndDate("Start Date", "End Date");
                    end;
                }
                field("Item Filter"; "Item Filter")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList_LP: Page "Item List";
                    begin
                        ItemList_LP.LookupMode(true);
                        if ItemList_LP.RunModal() = Action::LookupOK then begin
                            //Text := ItemList_LP.GetSelectionFilter();
                            Text := DelChr(ItemList_LP.GetSelectionFilter(), '=', Format(Apostrophe_G));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckItemFilter("Item Filter");
                    end;
                }
                field("Location Filter"; "Location Filter")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList_LP: Page "Location List";
                    begin
                        LocationList_LP.LookupMode(true);
                        if LocationList_LP.RunModal() = Action::LookupOK then begin
                            Text := DelChr(LocationList_LP.GetSelectionFilter(), '=', Format(Apostrophe_G));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckLocationFilter("Location Filter");
                    end;
                }
                field("Brand Filter"; "Brand Filter")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BrandsList_LP: Page "BET FN Brands List";
                    begin
                        BrandsList_LP.LookupMode(true);
                        if BrandsList_LP.RunModal() = Action::LookupOK then begin
                            Text := DelChr(BrandsList_LP.GetSelectionFilter(), '=', Format(Apostrophe_G));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckBrandFilter("Brand Filter");
                    end;
                }
                field("Season Filter"; "Season Filter")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Season_LP: Page "BET FN Season";
                    begin
                        Season_LP.LookupMode(true);
                        if Season_LP.RunModal() = Action::LookupOK then begin
                            Text := DelChr(Season_LP.GetSelectionFilter_FN(), '=', Format(Apostrophe_G));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckSeasonFilter("Season Filter");
                    end;
                }
                field("Item Category Filter"; "Item Category Filter")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCategories_LP: Page "Item Categories";
                    begin
                        ItemCategories_LP.LookupMode(true);
                        if ItemCategories_LP.RunModal() = Action::LookupOK then begin
                            Text := DelChr(ItemCategories_LP.GetSelectionFilter(), '=', Format(Apostrophe_G));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckItemCategoryFilter("Item Category Filter");
                    end;
                }
                field("Main Waregroup Filter"; "Main Waregroup Filter")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        MainWaregroup_LP: Page "BET FN Main Waregroup";
                    begin
                        MainWaregroup_LP.LookupMode(true);
                        if MainWaregroup_LP.RunModal() = Action::LookupOK then begin
                            Text := DelChr(MainWaregroup_LP.GetSelectionFilter(), '=', Format(Apostrophe_G));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckMainWaregroupFilter("Main Waregroup Filter");
                    end;
                }
                field("Division Filter"; "Division Filter")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Division_LP: Page "BET FN Division";
                    begin
                        Division_LP.LookupMode(true);
                        if Division_LP.RunModal() = Action::LookupOK then begin
                            Text := DelChr(Division_LP.GetSelectionFilter(), '=', Format(Apostrophe_G));
                            exit(true);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Clear(OLAPManagement_GC);
                        OLAPManagement_GC.CheckDivisionFilter("Division Filter");
                    end;
                }
            }
            part(Control5079217; "BET FN BI Test Tool ListPart")
            {
                ApplicationArea = All;
                SubPageLink = "Request ID" = FIELD("Request ID");
            }
            part(Control5079221; "BET FN BI Test Tool CardPart")
            {
                ApplicationArea = All;
                Provider = Control5079217;
                SubPageLink = "Rec ID" = FIELD("Rec ID"),
                              "Request ID" = FIELD("Request ID");
            }
            part(Control5079222; "BET FN BI Test Tool CardPart 2")
            {
                ApplicationArea = All;
                Provider = Control5079217;
                SubPageLink = "Rec ID" = FIELD("Rec ID"),
                              "Request ID" = FIELD("Request ID");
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    BITestToolResults_LT: Record "BET FN BI Test Tool Results";
                begin
                    OLAPManagement_GC.StartComparison(Rec, BITestToolResults_LT);
                end;
            }
        }
    }

    trigger OnInit()
    begin
        Apostrophe_G := 39;
    end;

    var
        OLAPManagement_GC: Codeunit "BET FN OLAP Mgt";
        Apostrophe_G: Char;
}

