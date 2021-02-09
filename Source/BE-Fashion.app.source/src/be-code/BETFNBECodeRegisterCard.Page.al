#pragma implicitwith disable
page 5079407 "BET FN BE-Code Register Card"
{
    ApplicationArea = All;
    Caption = 'BE-Code Register Card';
    PageType = Card;
    SourceTable = "BET FN BE-Code Register";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Filecontent; Rec.Content)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Content.';
                }
                field(Baseurl; Rec.Baseurl)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Baseurl.';
                }
                field(Path; Rec.Path)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Path.';
                }
                field(Parameters; Rec.Parameters)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Parameters.';
                }
            }
            group(Control1117300000)
            {
                ShowCaption = false;
                field("Resp. Message"; Rec."Resp. Message")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Response Message.';
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Picture.';
                }
                field("Sent Count"; Rec."Sent Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sent Count.';
                }
                field("Last Date Sent"; Rec."Last Date Sent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Date Sent.';
                }
                field("Last Time Sent"; Rec."Last Time Sent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Time Sent.';
                }
                field(Request; Rec.Request)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Request.';
                }
                field(Response; Rec.Response)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Response.';
                }
                field("Request Preview"; Rec."Request Preview")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Request Preview.';
                }
                field("Response Preview"; Rec."Response Preview")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Response Preview.';
                }
                field("Date Time"; Rec."Date Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Date Time.';
                }
                field("Last Modification User ID"; Rec."Last Modification User ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Modification User ID.';
                }
                field("Last Modification Date"; Rec."Last Modification Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Modification Date.';
                }
                field("Last Modification Time"; Rec."Last Modification Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Last Modification Time.';
                }
                field("Request Processed"; Rec."Request Processed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the request was processed.';
                }
                field("Request Failed"; Rec."Request Failed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the request failed.';
                }
            }
        }
        area(factboxes)
        {
            part(ItemPicture; "BET FN BE-Code Picture Preview")
            {
                ApplicationArea = All;
                Caption = 'Picture';
                SubPageLink = "Primary Key" = FIELD("Primary Key");
            }
            systempart(Control1117300021; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Control1117300005; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(SendRequest)
            {
                ApplicationArea = All;
                Caption = 'Send request';
                Image = BarCode;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Sends a web service request.';

                trigger OnAction()
                var
                    BETFNBECodeFunctions: Codeunit "BET FN BE-Code Functions";
                begin
                    BETFNBECodeFunctions.GetRestWebService(Rec);
                end;
            }
        }
    }
}

#pragma implicitwith restore

