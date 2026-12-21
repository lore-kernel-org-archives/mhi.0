Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797825854;
	b=lB9Bws5WLBYPRVSQKaAQGB454kGubwDz/GhfcXKTY6kU9+fYxnhfubX4fvXOkbrIdpHM
	 VDB4A9l9DDofax6uDx56v/xuTovREqzXE2ZLmkZBXjAV/tZhiME8DSJqdknhlKuB+jPvF
	 tDFAIfEcaHpcyzsttgHQw2guXJhZ1NLBoXg7aowYkRK8lJEVuuab+70Ci+Ws4bJ1zHkB8
	 PYwzaNGi7L08ujAja5DlsNLw/gFNpKNDAy2avS9Kb7VCNXMTCTZebUAjGpaITBPGfGf2j
	 xm79Z7MtE2sQwc/kBHAQkdw08WGtBPaURfOaDRtWUKPDoXTnvdvFAKkvYhdCG6Bgwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
	b=XZ/vqtoB+fQ0wXTeSeGsHYiq94F66tXARYb+5PYsQHW6NjZ1eI+uDbcpemBKvQLCo1i4
	 E2T/DhIRK+xadtBnllMBtx9DjK8oTJqXGDtjRLMIbAUBkCSfgQinaP/Ytdhs6CO5pPnmC
	 wrQKNeCewetgbPGrf3w3zpPAg4E8Ac+FHgS9jqwkvt5aDIqnxDKCi8xrsxcbyZ5TVQE4E
	 ZW1B2QEldezNnteTTG6awgcGEKsfWVPEbQXtnu2gjGDdXinEbwFRDBHHuPwWUF834fMZP
	 9GQyzUVun+VQUrMtavVz910Rws/J/JCFCDIDfAnP8IWYwx0whNImzyI9FfodQMYx8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ephq9g0E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MhxLqYlX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82F0606A332
	for <mhi@lists.linux.dev>; Mon, 21 Dec 2026 04:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82F0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ephq9g0E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MhxLqYlX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v0YK3810320
	for <mhi@lists.linux.dev>; Mon, 21 Dec 2026 04:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=; b=ephq9g0EB/+eUtF9
	vBIpIhBiME0bqOeDyCWvnRoumHcJ8tVwNd9TNtwKD/RCqL0JmqIg0j63VDO7/lft
	bfbYM/yIEjzomuHJnBsmUBXtimcAHfkys9JrHQzVJS2UOT5dGSkyED+0Iii4lHSx
	ppY39EiayQGm3emKmw0aJFkkGm3dmo87jTaDJ9C5gl6B8mVLWbtjz+tEUBm/YuZJ
	/Esh3eC7eyubYjlu9IyLAJGOjjFy6LEJ2Y+RBbnZ+3jDvlZEkmrVk6ebUNnuL2Il
	JG8QUvejGb2WTCUI0+E0xhqr3JCK6RBIK9N+0SSZj5wWlaVOnVDoESh9DaEki+GN
	1v4NSw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfcg23-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Mon, 21 Dec 2026 04:04:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so365941a91.0
        for <mhi@lists.linux.dev>; Sun, 20 Dec 2026 20:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797825852; x=1798430652; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
        b=MhxLqYlXHujfNXI/2G0ICdDN38vg15JlElEFxF60bja5sruEq/kx1s/m8lMrT61Ve4
         mCQ19yDtujFsn9FVcadepGCOUwAPMkvT/NJkUYls07g6PKydojASVYytY6Z1uxMfj++Z
         yfqeg9R6/7SBCLueZlN1EeJgGm7rc+a0aacbOfiuzFIVFovIjT7TqlJsrZNrMo2q7X7U
         dl5CXLYp+Uet9md2SoVR8fb+6TDGifne2wJ8BUii7bWCS8O6oFdbp1eCj3UUfoGWNd5V
         dhR8gZ1izvM6jdeQ7V5eP+pMw0Rw4D4wJbwKiB3BAbypnf/3q8104LuYW5hCqyNxGMm9
         gfAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825852; x=1798430652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fF+PEZdIxeyPhkQoe60a9ot/fDkDxNbxRL3uRxJqME=;
        b=txVl0cLky0AT5vKiftHaljVqp7MN/1Wih82II15oLjeCm+O+ra1wsquHWirF2UbtJu
         iaNowMX2MaNW5oIueWBrk5F2PDS0juYPqHS0l7OKE9Zscnv0IMnhhokAIsDCyoCNYINT
         mehsmqUFwB+PHeM+DyJ1OjOTLVkHXPeTNAz7X4ppd8zkyR67Y/ustd8CshP4tvPuu7IP
         k6wUTwPbYhnKR1ba2lJV3gvS1nupQK1xZfiG/oDDPGOOA/8aIh/tqeJVZORRl07KdhLc
         fw59aB73IobiYjCpnPEg5hQ+hMgGamRoL5F9nbOWy6RWEKO5ZkQ03cGFwtIonKnAWYfK
         R0ng==
X-Forwarded-Encrypted: i=1; AL+hErEszivYIzSP+dgqZHsomnwAYnnVFfWYRVaUBMBMgkbF0hdJA1i0mtbles9YGRQWfPOlz5w=@lists.linux.dev
X-Gm-Message-State: AB4q+uEENveVxyc4w1wGYGZ4L6lFF5HzCRIt17vSUE8olqhvBVXG8FjA
	fpZWVyl4A3iFB4y82ktedcrRRfsrHTFEN6ptMipcae3XYvGHyY0R316jn3OwkvdjSUUyLwDr7K6
	oPhuRX0hJTCOk/OpXPJN1LUkbov3asoTew1JZkyFo7h+UH0Y+qdVzMyg=
X-Gm-Gg: AZFdTZf39mWTP0MRrvRdYJzIupFt43I8Dd7GBms87XHsncYg3RbwqrF+YIRxwJQiBeQ
	4hZRezT+lOUKpEt4gvFvj5IHMkJlM08rRaptk7OgxJyiB0mcMQAG8dg/u7OCCMI0cQQS+eDXjCg
	qGjMk0y/cxWhbm6gKzXJUzUiwBvgwG6C9PE7KHaDBh93JPJSS+ZvD3oypXqiP0ofpJ5MOatELb0
	OWrPga754bb+SvGtygxAKJI4pmxRbEEVCbdfevNJSB1JVQFFGZmHJDpKAoCpJ/eefgeZAi/tQ2u
	dn+hxTOcGQ4W/QFElyrUXfN0c3IL2EwECNNmCmG2250QMk0rBmZnUSA3iGLCFbC1RwpQpJa7ksm
	2rxVOsyeUhfcjcwKBef5Px+cNB/QjuS1vJgbG+kvPkDki4L5R0PPCBo0Jt4thbaXcdcp5UGRHEw
	hQ3v/9kUmTuQ54sR5N8w==
X-Received: by 2002:a17:90b:560d:b0:3bb:9c32:1b1a with SMTP id 98e67ed59e1d1-3bb9c3237a4mr84182a91.12.1797825852097;
        Sun, 20 Dec 2026 20:04:12 -0800 (PST)
X-Received: by 2002:a17:90b:560d:b0:3bb:9c32:1b1a with SMTP id 98e67ed59e1d1-3bb9c3237a4mr84170a91.12.1797825851552;
        Sun, 20 Dec 2026 20:04:11 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm9951017a91.4.2026.12.20.20.04.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 20:04:11 -0800 (PST)
Message-ID: <6229c764-cd8f-42f6-bb57-4c05c0dd4e88@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:34:06 +0530
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] bus: mhi: ep: Fix slab cache destroy order on
 registration failure
To: Luyao Bai <bailuyao1997@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>,
        Yuho Choi <oss.patchbox@gmail.com>, Frank Li <Frank.Li@nxp.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220185409.3912428-1-bailuyao1997@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261220185409.3912428-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CmEbLAGUbQJVGmE3YPjTM3PzJz9P3ntw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfXwh4Nl90b0UND
 Kz/0ihwaWWUa+g7PGju6qn12Q0zgnyOAZpe7iGO6cUIhJMFr+0g0sqjzqT18+fSKvRqGXPYQY8X
 6bZfZ5xI9ykqhlu6zuqma2gFy6T5zEU=
X-Proofpoint-GUID: CmEbLAGUbQJVGmE3YPjTM3PzJz9P3ntw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX5i1eCR17TqZX
 It7/+HPHueYe/N+Z7CkJRsh+Ut63EXPZumhJQ++69PiVqBJqsGX1GoJO4lWLnJXqjgQdbeP7dcE
 toIV9wnrsMvIqOhd4zseZiCGdZviG7XdlwdVG4M4DonXnkb4pEzLbUgflcZ32m4TNWfTXbAInLo
 zxKBSy+R2nR5MBl6xFz77c/XmZMBW2odAIA4lt6zuju8Idj2bOqRfEqEmzDb3Mwk+ArpcopJr7I
 vXPiqyD55L6ItwZyX1Q0esnm0mt8GijWCPf0GZdb42nW14rvL3dUL9crVBY64mdo0DwpeSjN/lw
 miMrQO5kRFP44WkF8LtgYmZKrMaWMk4DeUM2jrnMXyJShFXHMfKs/fmeuhILS7P32MyJtINhNfn
 /n54kyIqb+GKoFCKBrkXsEGgHhmCKKDVg1EDqlvpUshDPi9w6v+2v5it71x1JXP5SGEOHgODeMs
 DPr7t7wM4Cp/JoUKYqg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28a53c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gqJ-sqv1lv1iOKuRV44A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011



On 12/21/2026 12:24 AM, Luyao Bai wrote:
> mhi_ep_register_controller() creates ev_ring_el_cache, then
> tre_buf_cache, then ring_item_cache, but the error labels release them
> as ring_item_cache, ev_ring_el_cache, tre_buf_cache.
>
> When creating ring_item_cache fails, the code jumps to
> err_destroy_tre_buf_cache, which only destroys tre_buf_cache, so
> ev_ring_el_cache is leaked. When creating tre_buf_cache fails, the code
> jumps to err_destroy_ev_ring_el_cache and then also calls
> kmem_cache_destroy() on the NULL tre_buf_cache, which is harmless but
> shows the order is wrong.
>
> Swap the two labels so the caches are destroyed in the reverse order of
> creation.
>
> This was found with an experimental script that looks for error labels
> whose order does not mirror the order in which the function acquires
> things. We wrote it for a research project that turns review feedback on
> earlier kernel patches into search rules. The hit was then checked by an
> AI code review agent, and I confirmed it by reading the code.
>
> I have no MHI endpoint hardware. I tested in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c, booted with slab_nomerge, with a test module
> that fills a struct mhi_ep_cntrl with stub callbacks and calls
> mhi_ep_register_controller() with the N-th allocation made to fail
> (fail-nth), for N = 1..151. Without this patch, each of the 4
> registrations that fail while creating the third cache leaves one
> mhi_ep_event_ring_el cache in /proc/slabinfo. With this patch, 6
> registrations fail at that step and no cache is left. Not tested with a
> real endpoint controller.
>
> Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> warnings.
>
> Fixes: 62210a26cd4f ("bus: mhi: ep: Use slab allocator where applicable")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
Reviewed-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.
> ---
>  drivers/bus/mhi/ep/main.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
>
> The test module used for the reproduction above is not part of this
> patch; I can send it if that is useful.
>
> diff --git a/drivers/bus/mhi/ep/main.c b/drivers/bus/mhi/ep/main.c
> index 4be20c368536..f84e409e75e0 100644
> --- a/drivers/bus/mhi/ep/main.c
> +++ b/drivers/bus/mhi/ep/main.c
> @@ -1587,10 +1587,10 @@ int mhi_ep_register_controller(struct mhi_ep_cntrl *mhi_cntrl,
>  	destroy_workqueue(mhi_cntrl->wq);
>  err_destroy_ring_item_cache:
>  	kmem_cache_destroy(mhi_cntrl->ring_item_cache);
> -err_destroy_ev_ring_el_cache:
> -	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
>  err_destroy_tre_buf_cache:
>  	kmem_cache_destroy(mhi_cntrl->tre_buf_cache);
> +err_destroy_ev_ring_el_cache:
> +	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
>  err_free_cmd:
>  	kfree(mhi_cntrl->mhi_cmd);
>  err_free_ch:
>
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

