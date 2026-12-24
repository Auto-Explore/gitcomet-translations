---
title: Forge Support Matrix
navTitle: Forge support matrix
description: Compare GitComet Pro desktop operations by forge and server version, including older self-hosted releases.
section: GitComet Pro
sectionTitle: GitComet Pro
sectionOrder: 8
order: 4
---

Compare the forge actions available in **GitComet Pro 1.0.5**. The matrix was checked on 25 November 2026. The **GHE.com** column describes Pro 1.0.6 and was checked on 8 December 2026: Pro 1.0.5 does not connect to GitHub Enterprise Cloud with data residency. The **Delete a merged pull request's branch** row describes Pro 1.1.0. If you use Pro 1.0.4 with GitHub Enterprise Server, see the [release comparison](#opening-a-private-pull-request-on-github-enterprise-server).

A linked version such as **1.26+** shows the first forge release on which GitComet offers that action. Hover over or select the version for details.

<a href="./forge-support-matrix.csv" download>Download the full matrix (CSV)</a>. In a spreadsheet, freeze the header row and the **Area** and **Operation** columns.

## Known issues

{% include "forge-support/known-issues.njk" %}

## Compare common operations

{% include "forge-support/common-operations.njk" %}

## All operations by forge

Open your forge, then choose a feature area. “Pull request” includes a GitLab merge request. For GitHub Enterprise Cloud accounts on `github.com`, use **GitHub.com**. For an enterprise address ending in `.ghe.com`, use **GHE.com**, which needs Pro 1.0.6 or later. For Gitea.com and Codeberg, use the detected Gitea or Forgejo version.

{% include "forge-support/all-operations.njk" %}

## Opening a private pull request on GitHub Enterprise Server

In **Pro 1.0.4**, Explore checks the GitHub Enterprise Server (GHES) version before loading pull requests. Pro 1.0.5 attempts the read even when Global Settings shows a version warning. The table assumes you have connected the right instance, approved the private repository on this device and given the credential read access. The **3.23.0-rc.1** profile in the full matrix describes the release candidate. [Forge connection setup](../forge-connections/#approve-repositories) · [Pro 1.0.4 release notes](https://gitcomet.dev/pro/changelog/#v1.0.4)

{% include "forge-support/private-pull-requests.njk" %}

## How to read the cells

{% from "forge-support/macros.njk" import status with context %}

| Cell | Meaning |
| --- | --- |
| {{ status("Yes") }} | GitComet offers this operation for the selected product and version. Your licence, local repository approval, account access, token scopes, repository settings and the state of the pull request or run can affect it. |
| {{ status("No") }} | This build has no native action for the operation on this profile. The forge may still offer it through its website or API. |
| [1.26+](#from-gitea-1-26) | This action requires a newer release of the same forge. In this example, GitComet offers the action from Gitea 1.26 onward. |
| {{ status("Known issue") }} | GitComet offers the action, but its request conflicts with the vendor API or failed on a configured server. Select the highlighted cell for the affected versions and what to do. |
| **{{ "Browser" | supportLabel }}** / **{{ "N/A" | supportLabel }}** | Browser opens the forge website for this action. N/A means the row is specific to a different product, such as GitHub's input limit. |
| **{{ "Best effort" | supportLabel }}** | The GHES version is below the 3.20 baseline for Pro 1.0.5 or its version is unknown. GitComet attempts the operation and the server decides whether it succeeds. The listed modes and limits for these releases also carry this qualification. |
| **{{ "Adapter only" | supportLabel }}** | GitComet can construct the request, but Explore needs an explicit permission for this pull request before it can offer the action. The connection does not supply that permission here. Use the forge website. |
| **{{ "If enabled" | supportLabel }}** / **{{ "Licensed feature" | supportLabel }}** | The repository must enable auto-merge, the GitHub merge queue or the GitLab merge train as applicable. GitLab must also confirm its licensed feature before GitComet offers the corresponding review verdict. |
| **{{ "Local" | supportLabel }}** / **{{ "Synced" | supportLabel }}** | Local drafts or viewed-file marks stay on this device. Synced marks use GitHub's viewed-file API, with local progress when the server lacks the necessary fields. |
| **{{ "Native review" | supportLabel }}** / **{{ "Draft notes" | supportLabel }}** | A native pending review lives on the forge until submission. GitLab stores individual draft notes until you publish them. |
| **{{ "Server search" | supportLabel }}** / **{{ "Loaded rows" | supportLabel }}** | Server search queries the forge. Loaded rows searches only results GitComet has already fetched. |
| **{{ "Registered app" | supportLabel }}** / **{{ "Hosted only" | supportLabel }}** | Browser sign-in requires an app registration in the desktop build. For Gitea and Forgejo it is available on Gitea.com and Codeberg respectively. Self-hosted instances use a token. |
| **{{ "Per-PR REST" | supportLabel }}** / **{{ "Batched GraphQL" | supportLabel }}** | GitComet fetches check summaries one pull request at a time or in a single query for several pull requests. |
| **{{ "Run ID" | supportLabel }}** / **{{ "Run lookup" | supportLabel }}** / **{{ "Server dependent" | supportLabel }}** | After starting a GitHub workflow, GitComet opens the run using the returned ID, or looks up the new run. Server dependent means it handles either response. An undetected GHES is assumed to allow 25 manual inputs. |
| **{{ "No inputs" | supportLabel }}** / **{{ "YAML only" | supportLabel }}** / **{{ "Project upload" | supportLabel }}** | Bitbucket Cloud's **Run again** needs a previous pipeline with known, empty inputs. Azure starts YAML pipelines in the app and sends classic pipelines to the website. GitLab returns a Markdown reference for a project upload. |
| **{{ "Needs REST 7.1" | supportLabel }}** | GitComet sends REST 7.1 requests. Microsoft lists REST 7.0 for Azure DevOps Server 2022 and 7.1 for Server 2022.1. [Microsoft's API version table](https://learn.microsoft.com/en-us/rest/api/azure/devops/#api-and-tfs-version-mapping) |

## Minimum forge versions

{% include "forge-support/versions.njk" %}

## What the tests cover

The matrix describes the desktop's actions. Adapter tests check which actions it advertises by product and version. Other tests check that the client stops unsupported writes before sending them. Those checks alone cannot establish which endpoints a vendor implements.

- **GitHub.com.** A live desktop session covered token connection and repository approval. A real repository test covered PR reads, draft and ready transitions, a branch update and a merge. CI for Pro 1.0.5 also checks both merge-queue requests against GitHub’s GraphQL schema. Pro 1.0.4 sends the wrong input when leaving a queue. In that release, open the pull request on GitHub to leave the queue. [GitHub’s dequeue input](https://docs.github.com/en/graphql/reference/pulls#dequeuepullrequestinput)
- **GitHub Enterprise Cloud with data residency (GHE.com).** A live desktop session on a trial enterprise, with a fine-grained token and a private repository, covered token connection, repository approval, the pull request, issue and Actions lists, opening a pull request, and creating, commenting on, labeling, assigning, closing and reopening an issue. The desktop's tests replay recordings of those sessions. Pull request writes, workflow runs, logs and artifacts were not exercised there, and those cells follow GitHub.com. A fine-grained token cannot read a pull request's check runs on any GitHub host. [Token permissions](../forge-connections/github/#token-permissions)
- **GitHub Enterprise Server.** Release-specific tests checked REST requests and GraphQL against GitHub's published schemas for 3.18, 3.19, 3.20, 3.21, 3.22 and 3.23.0-rc.1. The tests cover selected operations, including an approved private pull request read. They ran against mocks. Version 3.6 and undetected installations have fixture-based tests. For example, GitHub documents a merge queue on GHES 3.20, while GitComet leaves the queue controls unavailable there. [GHES 3.20 merge queues](https://docs.github.com/en/enterprise-server@3.20/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- **Gitea and Forgejo.** CI runs the desktop adapter against Gitea 1.25.0, 1.26.0 and 1.27.1 and Forgejo 17.0.2. It checks discovery, approved private PR reads and an issue write with independent read-back. On Gitea it also checks the thread-resolution error on 1.25.0 and both state changes on the two newer releases. Direct API tests added and removed PR reactions across all nine versions shown, even though the desktop has no reaction control. [Gitea API](https://docs.gitea.com/api/1.27/) · [Forgejo API](https://forgejo.org/docs/latest/user/api/usage/)
- **GitLab and Azure DevOps.** CI checks the GitLab adapter’s project lookup, merge request listing and pipeline job listing against the GitLab 19.5.1 schema. Separate direct API tests downloaded build artifacts from GitLab Self-Managed and Azure DevOps Services. GitComet omits native artifact downloads on both. The live GitLab server did not disclose its release. Azure DevOps Server requirements come from the desktop requests and Microsoft’s version table. [GitLab job artifacts API](https://docs.gitlab.com/api/job_artifacts/#download-job-artifacts-by-job-id) · [Azure build artifacts API](https://learn.microsoft.com/en-us/rest/api/azure/devops/build/artifacts/list?view=azure-devops-rest-7.1)
- **Bitbucket.** CI checks repository lookup, PR listing and a versioned PR edit against Data Center 8.18 and 10.2 schemas. Separate mocks checked the Cloud PR list and accepted a Data Center 10.2 repository creation request that the desktop omits. A live Cloud repository returned HTTP 410 for its retired issue tracker while its repository details returned 200. [Cloud issue tracker retirement](https://developer.atlassian.com/cloud/bitbucket/changelog/#CHANGE-3401) · [Data Center 10.2 OpenAPI](https://dac-static.atlassian.com/server/bitbucket/10.2.swagger.v3.json)

The remaining cells describe the desktop's implementation and version checks. The tests cover selected requests, fixtures and live installations. They do not establish vendor support or rejection for every operation and release.
