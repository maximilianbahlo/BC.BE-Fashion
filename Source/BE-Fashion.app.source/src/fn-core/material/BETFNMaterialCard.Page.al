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
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Class of Material"; Rec."Class of Material")
                {
                    ToolTip = 'Specifies the Class of Material.';
                }
                field("Function"; Rec."Function")
                {
                    ToolTip = 'Specifies the Function.';
                }
                field("Ingredient Content"; Rec."Ingredient Content")
                {
                    ToolTip = 'Specifies the Ingredient Content.';
                }
            }
            part(Control5079209; "BET FN Material Description")
            {
                SubPageLink = "Source Code" = field(Code);
                SubPageView = sorting(Type, "Source Code", "Line No.")
                              where(Type = const(Material));
            }
        }
        area(FactBoxes)
        {
            part(Control5079207; "BET FN Material Picture Part")
            {
                SubPageLink = Code = field(Code);
            }
            systempart(Control5079206; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Material")
            {
                Caption = 'Material';
                action("&External Procedures")
                {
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
                    Caption = 'Season colours';
                    ToolTip = 'Season colours';
                    Image = Category;
                    RunObject = page "BET FN Material Season Colours";
                    RunPageLink = "Material Code" = field(Code);
                    RunPageView = sorting("Material Code", Season, "Colour Description");
                }
                action("&Producer")
                {
                    Caption = 'Producer';
                    ToolTip = 'Producer';
                    Image = Vendor;
                    RunObject = page "BET FN Material Producer";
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

