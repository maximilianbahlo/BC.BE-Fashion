namespace BeTerna.Fashion.Demo.Core;

using Microsoft.Utilities;

/// <summary>
/// Obsolete placeholder for the published page extension ID 5240882.
/// </summary>
/// <remarks>
/// Kept only to pass the AppSource breaking-change validation (AS0029). Remove in the next release.
/// The functionality lives in BETFNCompanyCreatWiz.
/// </remarks>
#pragma warning disable AC0031
pageextension 5240882 "Company Creat Wiz" extends "Company Creation Wizard"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by page extension BETFNCompanyCreatWiz because of an object ID range conflict.';
    ObsoleteTag = '28.1';
}
#pragma warning restore AC0031
