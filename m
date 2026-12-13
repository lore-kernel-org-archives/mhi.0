Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159631;
	b=E1zE321TNEJgdYUsf32Yhlu5iZ5xOTPG8lHMtLVECzJZsfuSaalthO6fxeUUrgLLQq7J
	 JMLRic6F5jj1niYCTnDus7b8HhbEJWArmPsy2wW3teFFjBsF7YEfsC7p90Rlo9UliUkDw
	 pUBr/2BFeUO8w9oIP06IaGPPAb89dry9KM9967SufdShk5shqOf8E8vgoPyrKc8BMEGNi
	 3SPiV9hPhXMD8dnkZ9v0iSRomV1ZUczRFbT9nDlWrtwEhLwLPHKbuGFY2d07b9d3dcnPp
	 c9HScv7bPvOrBdUBcdsPL9u2GtFF6AcZL/e6fxx8hEaQIRcCOOeQ58hQcZMrW0AGdRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159631;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m7j5PaCH8muEbUUCY2qbL/tntd9ZpiFF1tO5tGFrQew=;
	b=3fZ7zMDUDaK044x/+G4W0Zc7/xPjzw3TNtF1nEXLI6ufghUQ137yaI4cHGixzLTKewbJ
	 MwbzbzjcgSqa6CkMvLQP1ym/pW5echKCbUoMRUMxpAHKXiZlnoRnUuS86mYKFs80Kdq6z
	 JS6aWivNDc+NZoRMSRJBUQdYVOsyz4l/8U6oEK16mTEpHUjfFOwmYwfU4O/rwE1gBXaZs
	 gw/ydjzsEaQd2V3qg0CQavalIXPliFkc/8o1WCQR7sc0bNPhVJqcmedJy5LWPWPu+ota6
	 ry/l5CJdDPBS2ho3umkI4qX7LcOK852ROQ0kyExzv0fWRxx3gs6nr83rzu792CJs8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZbCpVyvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0DF606A327
	for <mhi@lists.linux.dev>; Sun, 13 Dec 2026 11:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZbCpVyvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3F41F01562;
	Sun, 13 Dec 2026 11:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797159630;
	bh=m7j5PaCH8muEbUUCY2qbL/tntd9ZpiFF1tO5tGFrQew=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZbCpVyvWDxkmYdu1mHVJYHQ3i5GxAoIxFiSbMdvICn9z6donygYWeHLf84Q/KNBT5
	 mA8uqgUi84IBwxCWpgXWXIx1c0l8S4Z12NSE416EtiKSvCl+3IAPa6JBKo+hEqyX7b
	 04v/38tECbs45tO1INbshMgCDepcZR30Cado8IBs=
Date: Sun, 13 Dec 2026 11:50:07 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Subject: Re: [GIT PULL] MHI changes for v7.5
Message-ID: <2026121300-profound-antiques-448e@gregkh>
References: <ax1FgaCPeqLdZor7@debian>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax1FgaCPeqLdZor7@debian>

On Sat, Dec 12, 2026 at 06:38:27PM +0530, Manivannan Sadhasivam wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mani/mhi.git tags/mhi-for-v7.5

Pulled and pushed out, thanks.

greg k-h
