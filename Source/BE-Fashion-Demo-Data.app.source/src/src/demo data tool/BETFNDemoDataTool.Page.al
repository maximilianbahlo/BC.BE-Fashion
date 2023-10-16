page 50500 "BET FN Demo Data Tool"
{
    Caption = 'Fashion Demonstration Data Tool';
    UsageCategory = Administration;
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SaveValues = true;
    SourceTable = "BET FN Demo Data Setup";
    SourceTableView = WHERE("Primary Key" = FILTER(<> ''));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Starting Year"; Rec."Starting Year")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Starting Year field.';

                    trigger OnValidate()
                    begin
                        Rec."Working Date" := DMY2Date(1, 1, Rec."Starting Year");
                        Rec.Modify();
                    end;
                }
                field("Working Date"; Rec."Working Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Working Date field.';
                }
                field("Data Language ID"; Rec."Data Language ID")
                {
                    ApplicationArea = All;
                    LookupPageID = "Windows Languages";
                    ToolTip = 'Specifies the value of the Data Language ID field.';
                }
                field("Data Language Name"; Rec."Data Language Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Data Language Name field.';
                }
                field("Data Type"; Rec."Data Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Data Type field.';
                }
            }
            group("Country/Region")
            {
                Caption = 'Country/Region';
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Country/Region Code field.';
                }
                field("Language Code"; Rec."Language Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Language Code field.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Currency Code field.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Create Demo Data")
            {
                ApplicationArea = All;
                Caption = '&Create Demo Data';
                ToolTip = 'Executes the &Create Demo Data action.';

                trigger OnAction()
                var
                    BETFNFashionSetup: Record "BET FN Fashion Setup";
                    NotTestDatabaseErr: Label 'Demonstration data can only be created in test database.';
                    CreateDemoData1Qst: Label 'Do you want to create Fashion demo data?';
                    CreateDemoData2Qst: Label 'Do you want to create Fashion demo data? This action cannot be undone and creating demo data can take a couple of minutes.';
                begin
                    BETFNFashionSetup.Get();
                    if BETFNFashionSetup."Test Database" then begin
                        if Dialog.Confirm(CreateDemoData1Qst) then
                            if Dialog.Confirm(CreateDemoData2Qst) then
                                Codeunit.Run(Codeunit::"BET FN Create Demo Data");
                    end
                    else
                        Error(NotTestDatabaseErr);
                end;
            }
        }
        area(Promoted)
        {
            actionref("&Create Demo Data_Promoted"; "&Create Demo Data")
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            // Replace the values with your Country codes.
            Rec."Country/Region Code" := 'DE';
            // Use EUR if you are in Economic and Monetary Union (EMU).
            Rec."Currency Code" := 'EUR';
            // Should be the same for all countries.
            // "Starting Year" is hardcode due to training material
            Rec."Starting Year" := Date2DMY(20220101D, 3) + 1;
            Rec."Working Date" := DMY2Date(1, 1, Rec."Starting Year");
            Rec.Insert(true);
        end;
        Rec.Validate("Data Language ID", GlobalLanguage());
        Rec.Modify(true);
    end;
}

