# Checking the earlier results

The [Round 74 report](Continuations/Early_187_Witsenhausen_Round74_Report.pdf) is the earliest signed document located here. Its signed creation action records 2026-10-02 23:25:14.508391 UTC. The timestamp token records 23:25:15.087873 UTC. The Library creation field is 23:25:17.005476 UTC. These are three different events.

## What another reader can check

* [OpenAI Verify](https://openai.com/verify) accepts original PDFs for provenance checks. Use the original signed file, since printing or merging can remove credentials. The local procedure below avoids sending research files to a website.
* [Credentials.csv](Credentials.csv) contains the checks for 95 additional PDFs. For 39 files, the OpenAI Media Service signing chain was trusted, the claim signature verified and the PDF data hash matched. The signed action includes the reported creation time. The timestamp digest matched, but the validator reported timeStamp.untrusted for the timestamp authority. Online OCSP fetching was skipped. The remaining 56 PDFs lacked a readable C2PA manifest, including the July 31 manuscript.
* The Library dates in [File-records.csv](File-records.csv) are exported metadata. They are outside the signed claims. For an independent comparison, use viewer access to the original Library object, where available, and compare its service-returned dates and file digest. A newly uploaded copy has its own record. For extracted files, compare the parent archive separately using [Earlier-sources.csv](Earlier-sources.csv).
* No matching receipt for the additional results was found among the 40 OpenTimestamps receipts checked in the repository. Existing v2 and v3 receipts concern those exact manuscript copies. No signature or hash here establishes authorship, novelty or correctness.

## Reproduce locally

Run these commands in this directory with Python 3 and curl. The script checks the 281 additional files against the inventory and reads the PDF credentials directly. It retrieves the two public [C2PA trust lists](https://github.com/c2pa-org/conformance-public/tree/main/trust-list). It does not upload documents. Inspect the source or use an independent C2PA reader.

    python3 -m pip install c2pa-python==0.39.2
    python3 Verify.py > rechecked.csv
    diff -u Credentials.csv rechecked.csv

Trust lists change. The SHA-256 digests used on December 18, 2026 were

    62673a9e68e30f953eda65b4171e980ee111e1f12385989b1230fdfe787bfae8  C2PA-TRUST-LIST.pem
    eca8347ee71e31d226e00c85b15aca356116fefe6c26ed8c0ee1f954115b1990  C2PA-TSA-TRUST-LIST.pem

The existing 112 files remain in the repository. After merging with the original directory, run the full checksum check.

    sha256sum -c SHA256SUMS

## Signed research reports

All times in this table are UTC. The creation action is part of the signed claim. The token column gives the time reported by the timestamp authority, whose trust chain remains unconfirmed. The final two columns reproduce Library metadata. Each link opens the exact signed PDF.

| Report | Signed creation action | Timestamp token | Library creation | Library modification |
|---|---|---|---|---|
| [Round74 Report](Continuations/Early_187_Witsenhausen_Round74_Report.pdf) | 2026-10-02 23:25:14.508391Z | 2026-10-02 23:25:15.087873Z | 2026-10-02 23:25:17.005476Z | 2026-10-02 23:25:17.005476Z |
| [Round75 Report](Continuations/Early_190_Witsenhausen_Round75_Report.pdf) | 2026-10-03 01:44:03.279007Z | 2026-10-03 01:44:03.938923Z | 2026-10-03 01:44:06.122671Z | 2026-10-03 01:44:06.122671Z |
| [Round76 Report](Continuations/Early_191_Witsenhausen_Round76_Report.pdf) | 2026-10-03 18:43:36.312209Z | 2026-10-03 18:43:36.867253Z | 2026-10-03 18:43:38.978738Z | 2026-10-03 18:43:38.978738Z |
| [Round78 Report](Continuations/Early_194_Witsenhausen_Round78_Report.pdf) | 2026-10-04 02:48:32.305604Z | 2026-10-04 02:48:32.812861Z | 2026-10-04 02:48:34.504395Z | 2026-10-04 02:48:34.504395Z |
| [Round79 Report](Continuations/Early_197_Witsenhausen_Round79_Report.pdf) | 2026-10-04 21:26:47.124614Z | 2026-10-04 21:26:47.497619Z | 2026-10-04 21:26:49.364561Z | 2026-10-04 21:26:49.364561Z |
| [Round80 Literature Audit](Continuations/Early_198_Witsenhausen_Round80_Literature_Audit.pdf) | 2026-10-04 22:02:21.976922Z | 2026-10-04 22:02:22.390021Z | 2026-10-04 22:02:23.852401Z | 2026-10-04 22:02:23.852401Z |
| [Round81 Report](Continuations/Early_203_Witsenhausen_Round81_Report.pdf) | 2026-10-05 04:24:44.023059Z | 2026-10-05 04:24:44.438615Z | 2026-10-05 04:24:46.008506Z | 2026-10-05 04:24:46.008506Z |
| [Round82 Report](Continuations/Early_207_Witsenhausen_Round82_Report.pdf) | 2026-10-05 05:54:43.744455Z | 2026-10-05 05:54:44.169066Z | 2026-10-05 05:54:45.473556Z | 2026-10-05 05:54:45.473556Z |
| [Round83 Report](Continuations/Early_208_Witsenhausen_Round83_Report.pdf) | 2026-10-05 15:04:33.370209Z | 2026-10-05 15:04:33.921659Z | 2026-10-05 15:04:36.672498Z | 2026-10-05 15:04:36.672498Z |
| [Round84 Report](Continuations/Early_210_Witsenhausen_Round84_Report.pdf) | 2026-10-05 21:35:43.912066Z | 2026-10-05 21:35:44.343366Z | 2026-10-05 21:35:46.205410Z | 2026-10-05 21:35:46.205410Z |
| [Round85 Report](Continuations/Early_211_Witsenhausen_Round85_Report.pdf) | 2026-10-06 02:56:08.980659Z | 2026-10-06 02:56:09.370223Z | 2026-10-06 02:56:11.366022Z | 2026-10-06 02:56:11.366022Z |
| [Round86 Report](Continuations/Early_212_Witsenhausen_Round86_Report.pdf) | 2026-10-06 04:28:04.723588Z | 2026-10-06 04:28:05.116581Z | 2026-10-06 04:28:07.278895Z | 2026-10-06 04:28:07.278895Z |
| [Round87 Report](Continuations/Early_213_Witsenhausen_Round87_Report.pdf) | 2026-10-06 15:53:19.689423Z | 2026-10-06 15:53:20.370909Z | 2026-10-06 15:53:25.664021Z | 2026-10-06 15:53:25.664021Z |
| [Round88 Report](Continuations/Early_214_Witsenhausen_Round88_Report.pdf) | 2026-10-06 20:29:17.574477Z | 2026-10-06 20:29:17.988256Z | 2026-10-06 20:29:22.269747Z | 2026-10-06 20:29:22.269747Z |
| [Round89 Report](Continuations/Early_215_Witsenhausen_Round89_Report.pdf) | 2026-10-06 23:37:11.874236Z | 2026-10-06 23:37:12.282310Z | 2026-10-06 23:37:16.625179Z | 2026-10-06 23:37:16.625179Z |
| [Round90 Report](Continuations/Early_216_Witsenhausen_Round90_Report.pdf) | 2026-10-07 04:52:13.892660Z | 2026-10-07 04:52:14.509015Z | 2026-10-07 04:52:19.145902Z | 2026-10-07 04:52:19.145902Z |
| [Round91 Report](Continuations/Early_217_Witsenhausen_Round91_Report.pdf) | 2026-10-08 03:11:44.665273Z | 2026-10-08 03:11:45.109814Z | 2026-10-08 03:11:51.201759Z | 2026-10-08 03:11:51.201759Z |
| [Round92 Report](Continuations/Early_218_Witsenhausen_Round92_Report.pdf) | 2026-10-08 05:55:13.305594Z | 2026-10-08 05:55:13.695830Z | 2026-10-08 05:55:19.404811Z | 2026-10-08 05:55:19.404811Z |
| [Round93 Report](Continuations/Early_219_Witsenhausen_Round93_Report.pdf) | 2026-10-08 17:24:14.147668Z | 2026-10-08 17:24:14.749681Z | 2026-10-08 17:24:22.589551Z | 2026-10-08 17:24:22.589551Z |
| [Round94 Report](Continuations/Early_220_Witsenhausen_Round94_Report.pdf) | 2026-10-08 19:23:16.210899Z | 2026-10-08 19:23:16.796267Z | 2026-10-08 19:23:23.744648Z | 2026-10-08 19:23:23.744648Z |
| [Round95 Report](Continuations/Early_221_Witsenhausen_Round95_Report.pdf) | 2026-10-08 20:15:36.885767Z | 2026-10-08 20:15:37.408084Z | 2026-10-08 20:15:43.867145Z | 2026-10-08 20:15:43.867145Z |
| [Round96 Report](Continuations/Early_222_Witsenhausen_Round96_Report.pdf) | 2026-10-08 21:29:24.724726Z | 2026-10-08 21:29:25.286775Z | 2026-10-08 21:29:33.992019Z | 2026-10-08 21:29:33.992019Z |
| [Round97 Report](Continuations/Early_223_Witsenhausen_Round97_Report.pdf) | 2026-10-08 22:05:30.027277Z | 2026-10-08 22:05:30.495606Z | 2026-10-08 22:05:44.829247Z | 2026-10-08 22:05:44.829247Z |
| [Round98 Report](Continuations/Early_224_Witsenhausen_Round98_Report.pdf) | 2026-10-09 01:09:34.832542Z | 2026-10-09 01:09:35.245598Z | 2026-10-09 01:09:48.597720Z | 2026-10-09 01:09:48.597720Z |
| [Round99 Report](Continuations/Early_225_Witsenhausen_Round99_Report.pdf) | 2026-10-09 04:03:03.647770Z | 2026-10-09 04:03:04.129701Z | 2026-10-09 04:03:18.566823Z | 2026-10-09 04:03:18.566823Z |
| [Round100 Report](Continuations/Early_226_Witsenhausen_Round100_Report.pdf) | 2026-10-09 05:29:34.033984Z | 2026-10-09 05:29:34.510663Z | 2026-10-09 05:29:54.586773Z | 2026-10-09 05:29:54.586773Z |
| [Round101 Report](Continuations/Early_227_Witsenhausen_Round101_Report.pdf) | 2026-10-09 15:34:17.177564Z | 2026-10-09 15:34:17.855109Z | 2026-10-09 15:34:22.722305Z | 2026-10-09 15:34:22.722305Z |
| [Round102 Report](Continuations/Early_228_Witsenhausen_Round102_Report.pdf) | 2026-10-09 16:13:19.135914Z | 2026-10-09 16:13:19.996772Z | 2026-10-09 16:13:25.696444Z | 2026-10-09 16:13:25.696444Z |
| [Continuation Checked Report](Continuations/Early_229_Witsenhausen_Continuation_Checked_Report.pdf) | 2026-10-09 20:08:53.063325Z | 2026-10-09 20:08:53.605747Z | 2026-10-09 20:08:55.184051Z | 2026-10-09 20:08:55.184051Z |
| [Round104 Report](Continuations/Early_230_Witsenhausen_Round104_Report.pdf) | 2026-10-09 20:41:58.528135Z | 2026-10-09 20:41:58.998621Z | 2026-10-09 20:42:00.559153Z | 2026-10-09 20:42:00.559153Z |
| [Round105 Report](Continuations/Early_231_Witsenhausen_Round105_Report.pdf) | 2026-10-09 21:26:52.119620Z | 2026-10-09 21:26:52.541262Z | 2026-10-09 21:26:54.363985Z | 2026-10-09 21:26:54.363985Z |
| [Round106 Report](Continuations/Early_232_Witsenhausen_Round106_Report.pdf) | 2026-10-09 22:16:48.203986Z | 2026-10-09 22:16:48.706324Z | 2026-10-09 22:16:51.034685Z | 2026-10-09 22:16:51.034685Z |
| [Round107 Report](Continuations/Early_233_Witsenhausen_Round107_Report.pdf) | 2026-10-10 02:56:43.947866Z | 2026-10-10 02:56:44.311464Z | 2026-10-10 02:56:46.657793Z | 2026-10-10 02:56:46.657793Z |
| [Round108 Report](Continuations/Early_234_Witsenhausen_Round108_Report.pdf) | 2026-10-10 03:45:11.968128Z | 2026-10-10 03:45:12.377776Z | 2026-10-10 03:45:14.971124Z | 2026-10-10 03:45:14.971124Z |
| [Round109 Report](Continuations/Early_235_Witsenhausen_Round109_Report.pdf) | 2026-10-10 05:22:53.463110Z | 2026-10-10 05:22:54.033215Z | 2026-10-10 05:23:09.810813Z | 2026-10-10 05:23:09.810813Z |
| [Checked Continuation 2026-10-10](Continuations/Early_236_Witsenhausen_Checked_Continuation_2026-10-10.pdf) | 2026-10-10 16:18:35.323841Z | 2026-10-10 16:18:36.131775Z | 2026-10-10 16:18:38.235774Z | 2026-10-10 16:18:38.235774Z |
| [Structural And Hessian Addendum 2026-10-10](Manuscripts/Early_238_Witsenhausen_Structural_And_Hessian_Addendum_2026-10-10.pdf) | 2026-10-10 17:29:39.947794Z | 2026-10-10 17:29:40.382195Z | 2026-10-10 17:29:42.961758Z | 2026-10-10 17:29:42.961758Z |
| [Global Contact And Curvature 2026-10-10](Manuscripts/Early_239_Witsenhausen_Global_Contact_And_Curvature_2026-10-10.pdf) | 2026-10-10 18:25:38.746228Z | 2026-10-10 18:25:39.161762Z | 2026-10-10 18:25:44.104838Z | 2026-10-10 18:25:44.104838Z |
| [Checked Continuation 2026-10-12](Continuations/Early_240_Witsenhausen_Checked_Continuation_2026-10-12.pdf) | 2026-10-12 03:42:36.534373Z | 2026-10-12 03:42:37.007010Z | 2026-10-12 03:42:38.374266Z | 2026-10-12 03:42:38.374266Z |
