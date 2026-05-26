#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AL0432
#pragma warning disable LC0034
#pragma warning disable LC0005
#pragma warning disable LC0064
#pragma warning disable AA0247
#pragma warning disable FC0002
page 5594430 "BET FD Demo Data Tool"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';

    Caption = 'Fashion Demonstration Data Tool';
    UsageCategory = None;
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SaveValues = true;
    SourceTable = "BET FD Demo Data Setup";
    // SourceTableView = WHERE("Primary Key" = FILTER(<> ''));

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
                Image = Action;

                trigger OnAction()
                var
                    BETFNFashionSetup: Record "BET FN Fashion Setup";
                    ErrorInfo: ErrorInfo;
                    NotTestDatabaseTitleErr: Label 'Test database must be activated.';
                    NotTestDatabaseErr: Label 'Demonstration data can only be created in test database. Please activate the test database setting in BE-terna Fashion Setup.';
                    CreateDemoData1Qst: Label 'Do you want to create Fashion demo data?';
                    CreateDemoData2Qst: Label 'Do you want to create Fashion demo data? This action cannot be undone and creating demo data can take a couple of minutes.';
                    OpenFashionSetupLbl: Label 'Open Fashion Setup';
                begin
                    BETFNFashionSetup.Get();
                    if BETFNFashionSetup."Test Database" then begin
                        if Dialog.Confirm(CreateDemoData1Qst) then
                            if Dialog.Confirm(CreateDemoData2Qst) then
                                Codeunit.Run(Codeunit::"BET FD Create Demo Data");
                    end
                    else begin
                        ErrorInfo.DataClassification := ErrorInfo.DataClassification::CustomerContent;
                        ErrorInfo.ErrorType := ErrorInfo.ErrorType::Client;
                        ErrorInfo.Title := NotTestDatabaseTitleErr;
                        ErrorInfo.Message := NotTestDatabaseErr;
                        ErrorInfo.AddAction(OpenFashionSetupLbl, Codeunit::"BET FD Create Demo Data", 'OpenFashionSetup');
                        Error(ErrorInfo);
                    end;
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
            Rec."Starting Year" := Date2DMY(20230101D, 3) + 1;
            Rec."Working Date" := DMY2Date(1, 1, Rec."Starting Year");
            Rec.Insert(true);
        end;
        Rec.Validate("Data Language ID", GlobalLanguage());
        Rec.Modify(true);
    end;
}

