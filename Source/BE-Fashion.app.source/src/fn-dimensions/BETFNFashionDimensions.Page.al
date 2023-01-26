/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
page 5079387 "BET FN Fashion Dimensions"
{
    ApplicationArea = All;
    Caption = 'Fashion Dimensions';
    PageType = List;
    SourceTable = "BET FN Fashion Dimensions";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field("Code Caption"; Rec."Code Caption")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code Caption.';
                }
                field("Filter Caption"; Rec."Filter Caption")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Filter Caption.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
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
            group("Di&mension")
            {
                Caption = 'Di&mension';
                action("&Values")
                {
                    ApplicationArea = All;
                    Caption = '&Values';
                    Tooltip = '&Values';
                    Image = View;

                    trigger OnAction()
                    var
                        CodeNotAllocatedErr: Label 'Code %1 is not allocated in Fashion Setup.', Comment = '%1';
                    begin
                        FashionSetup_GT.Get();

                        case Rec.Code of
                            FashionSetup_GT.FDim1:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim1);
                                    Dim1_GP.Caption(FashDim_GT.Name);
                                    Dim1_GP.RunModal();
                                    Clear(Dim1_GP);
                                end;
                            FashionSetup_GT.FDim2:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim2);
                                    Dim2_GP.Caption(FashDim_GT.Name);
                                    Dim2_GP.RunModal();
                                    Clear(Dim2_GP);
                                end;
                            FashionSetup_GT.FDim3:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim3);
                                    Dim3_GP.Caption(FashDim_GT.Name);
                                    Dim3_GP.RunModal();
                                    Clear(Dim3_GP);
                                end;
                            FashionSetup_GT.FDim4:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim4);
                                    Dim4_GP.Caption(FashDim_GT.Name);
                                    Dim4_GP.RunModal();
                                    Clear(Dim4_GP);
                                end;
                            FashionSetup_GT.FDim5:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim5);
                                    Dim5_GP.Caption(FashDim_GT.Name);
                                    Dim5_GP.RunModal();
                                    Clear(Dim5_GP);
                                end;
                            FashionSetup_GT.FDim6:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim6);
                                    Dim6_GP.Caption(FashDim_GT.Name);
                                    Dim6_GP.RunModal();
                                    Clear(Dim6_GP);
                                end;
                            FashionSetup_GT.FDim7:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim7);
                                    Dim7_GP.Caption(FashDim_GT.Name);
                                    Dim7_GP.RunModal();
                                    Clear(Dim7_GP);
                                end;
                            FashionSetup_GT.FDim8:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim8);
                                    Dim8_GP.Caption(FashDim_GT.Name);
                                    Dim8_GP.RunModal();
                                    Clear(Dim8_GP);
                                end;
                            FashionSetup_GT.FDim9:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim9);
                                    Dim9_GP.Caption(FashDim_GT.Name);
                                    Dim9_GP.RunModal();
                                    Clear(Dim9_GP);
                                end;
                            FashionSetup_GT.FDim10:
                                begin
                                    FashDim_GT.Get(FashionSetup_GT.FDim10);
                                    Dim10_GP.Caption(FashDim_GT.Name);
                                    Dim10_GP.RunModal();
                                    Clear(Dim10_GP);
                                end
                            else begin
                                Error(CodeNotAllocatedErr, Rec.Code);
                            end;
                        end;
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Values_Promoted"; "&Values")
                {
                }
            }
        }
    }

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        FashDim_GT: Record "BET FN Fashion Dimensions";
        Dim1_GP: Page "BET FN Fashion Dimension 1";
        Dim2_GP: Page "BET FN Fashion Dimension 2";
        Dim3_GP: Page "BET FN Fashion Dimension 3";
        Dim4_GP: Page "BET FN Fashion Dimension 4";
        Dim5_GP: Page "BET FN Fashion Dimension 5";
        Dim6_GP: Page "BET FN Fashion Dimension 6";
        Dim7_GP: Page "BET FN Fashion Dimension 7";
        Dim8_GP: Page "BET FN Fashion Dimension 8";
        Dim9_GP: Page "BET FN Fashion Dimension 9";
        Dim10_GP: Page "BET FN Fashion Dimension 10";
}

