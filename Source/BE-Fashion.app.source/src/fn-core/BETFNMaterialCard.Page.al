/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079342 "BET FN Material Card"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Material Card';
    PageType = ListPlus;
    SourceTable = "BET FN Material";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Class of Material"; Rec."Class of Material")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Class of Material.';
                }
                field("Function"; Rec."Function")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Function.';
                }
                field("Ingredient Content"; Rec."Ingredient Content")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ingredient Content.';
                }
            }
            part(Control5079209; "BET FN Material Description")
            {
                ApplicationArea = All;
                SubPageLink = "Source Code" = field(Code);
                SubPageView = sorting(Type, "Source Code", "Line No.")
                              where(Type = const(Material));
            }
        }
        area(factboxes)
        {
            part(Control5079207; "BET FN Material Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = Code = field(Code);
            }
            systempart(Control5079206; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Material")
            {
                Caption = 'Material';
                action("&External Procedures")
                {
                    ApplicationArea = All;
                    Caption = 'External Procedures';
                    ToolTip = 'External Procedures';
                    Image = ExternalDocument;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        // [fashion-documents] ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                        // ...[fashion-documents]
                    end;
                }
                action("&Season colours")
                {
                    ApplicationArea = All;
                    Caption = 'Season colours';
                    ToolTip = 'Season colours';
                    Image = Category;
                    RunObject = Page "BET FN Material Season Colours";
                    RunPageLink = "Material Code" = field(Code);
                    RunPageView = sorting("Material Code", Season, "Colour Description");
                }
                action("&Producer")
                {
                    ApplicationArea = All;
                    Caption = 'Producer';
                    ToolTip = 'Producer';
                    Image = Vendor;
                    RunObject = Page "BET FN Material Producer";
                    RunPageLink = Type = const(Material),
                                  Code = field(Code);
                    RunPageView = sorting(Type, Code, "Start Date");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&External Procedures_Promoted"; "&External Procedures")
                {
                }
            }
        }
    }
}

