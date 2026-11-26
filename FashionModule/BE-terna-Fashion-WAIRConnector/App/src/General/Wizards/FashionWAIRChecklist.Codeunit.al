namespace BeTerna.Fashion.WAIRConnector;

using System.Environment;
using System.Environment.Configuration;
using System.Reflection;

/// <summary>
/// Codeunit Fashion-WAIR Checklist is responsible for initializing the checklist for the WAIR Connector solution
/// </summary>
codeunit 5241094 "Fashion-WAIR Checklist"
{
    Access = Internal;

    /// <summary>
    /// Initializes the checklist depending on whether the current company is an evaluation company or not.
    /// </summary>
    /// <remarks>
    /// Uses the current company context and the Checklist codeunit to determine and perform the appropriate initialization.
    /// </remarks>
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"System Initialization", OnAfterLogin, '', false, false)]
    local procedure SystemInitialization_OnAfterLogin()
    var
        Company: Record Company;
        Checklist: Codeunit Checklist;
    begin
        if not Checklist.ShouldInitializeChecklist(false) then
            exit;

        Company.SetLoadFields("Evaluation Company");
        if not Company.Get(CompanyName()) then
            exit;

        if Company."Evaluation Company" then
            InitializeChecklistForEvaluationCompanies()
        else
            InitializeChecklistForNonEvaluationCompanies();

        Checklist.MarkChecklistSetupAsDone();
    end;

    local procedure InitializeChecklistForEvaluationCompanies()
    var
        TempAllProfiles: Record "All Profile" temporary;
        Checklist: Codeunit Checklist;
        GuidedExperience: Codeunit "Guided Experience";
        GuidedExperienceType: Enum "Guided Experience Type";
    begin
        // all roles
        GetAllRoles(TempAllProfiles);
        GuidedExperience.InsertLearnLink('Introduction', 'Introduction', 'Introduction to BE-terna Fashion.', 10, 'https://fashion.help.be-terna.com/');
        Checklist.Insert(GuidedExperienceType::Learn, 'https://fashion.help.be-terna.com/', 1000, TempAllProfiles, true);
        Checklist.Insert(GuidedExperienceType::"Assisted Setup", ObjectType::Page, Page::"Fashion-WAIR Wizard", 2000, TempAllProfiles, true);
        Checklist.Insert(GuidedExperienceType::"Manual Setup", ObjectType::Page, Page::"Fashion-WAIR Setup", 3000, TempAllProfiles, true);
    end;

    local procedure InitializeChecklistForNonEvaluationCompanies()
    var
        TempAllProfiles: Record "All Profile" temporary;
        Checklist: Codeunit Checklist;
        GuidedExperience: Codeunit "Guided Experience";
        GuidedExperienceType: Enum "Guided Experience Type";
    begin
        // all roles
        GetAllRoles(TempAllProfiles);
        GuidedExperience.InsertLearnLink('Introduction', 'Introduction', 'Introduction to BE-terna Fashion.', 10, 'https://fashion.help.be-terna.com/');
        Checklist.Insert(GuidedExperienceType::Learn, 'https://fashion.help.be-terna.com/', 1000, TempAllProfiles, true);
        Checklist.Insert(GuidedExperienceType::"Assisted Setup", ObjectType::Page, Page::"Fashion-WAIR Wizard", 2000, TempAllProfiles, true);
        Checklist.Insert(GuidedExperienceType::"Manual Setup", ObjectType::Page, Page::"Fashion-WAIR Setup", 3000, TempAllProfiles, true);
    end;

    local procedure GetAllRoles(var TempAllProfiles: Record "All Profile" temporary)
    begin
        AddRoleToList(TempAllProfiles, Page::"Fashion-Wair Role Center");
    end;

    local procedure AddRoleToList(var TempAllProfile: Record "All Profile" temporary; RoleCenterID: Integer)
    var
        AllProfile: Record "All Profile";
    begin
        AllProfile.SetRange("Role Center ID", RoleCenterID);
        AddRoleToList(AllProfile, TempAllProfile);
    end;

    local procedure AddRoleToList(var AllProfile: Record "All Profile"; var TempAllProfile: Record "All Profile" temporary)
    begin
        if AllProfile.FindFirst() then begin
            TempAllProfile.TransferFields(AllProfile);
            TempAllProfile.Insert(false);
        end;
    end;
}