Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501929;
	b=3Kz9x6f6SmQsgjDjvWIygpAB4bKS1FAjQ/BEdSJg3jwnpwSQkxjZ1YzNsWLqbd9CFbXs
	 UqNVsKcz3QKd/uo7y65ZLmTCWyydOqYbsAC10RgHZlA66rbvuyLxfSZaM9GwukK8HU7rq
	 e38OG7XsPc5GutzP/ucGAaDRDMblusZw1dCnHAtRa1YPMOJNhuuCo+jRd4Dh2mh6w4owd
	 GK9i4GKnI/RVoZJiUIRQnOxESli+n/imxzKicVHxSU1ehOEixdUWyAdHTde6K7OopccBL
	 f2nsHvJKhLjGuAqZk1KdplEC5SGg1cYnkFPOpQ5D34sULZadQxPLXqZ6NyIBpFpXWhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=KSs96i59T1LPCP9ir95g8hC7A7kIp9sWSQSpJu9EmRTDBGnR/B3q1HLWo4+RavVivEU7
	 GrJwOosj39rNWIXwAXxm8MSYeznux0PI0F4HP6YK0Ees6nkwZK/vqNJ1WnV9pXNIsUlun
	 YrO/s5L9B5svzkK8YE6thH03V2GQlFobQmmLfiz09tGGIrh5lnc0HktVFxPa1hdzYOOwm
	 eJSjaArZK6LA3K0YJ55DYLaAfA7jJPJbBfzw1dX5gOzxaZNYt1oOIC2N1xKbg1MZ8vEhE
	 xhwPqeU2Yinoso1tNHt6nFNupM/so22wxMpNQgJXDaHUg6yPI9EEZD3mmnl1xfx0wcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2W1TJzT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A364606A329
	for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A364606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2W1TJzT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso312134f8f.2
        for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=f2W1TJzTG/grM7tegotAUKjoqXxEOdm7OunEKhr+7uHLMcphUgxAS15KGxW/K3eMBA
         di17cgjJd6PskQiIwSio2LKHMa8tCq0mUyUwX5gx+N1knXy/mplL/ttfD4gRoiohYWtX
         bpCA7xLPNb3PSv2FttJgN0G9QySgTuA/S1EA6xKe558WzmgEpM8oaoV35kGmMuu5bt7R
         feenUXfywxhietok08EGSIkmkItBek5Ldc0r3gspP12DaAXiV+yCU9UNJGypge3AB6SS
         o7gtuOBYrz3D3o5NMbzFPaqOO4w9JFxuHbSVI5kQk6B0rDZeqm1C2FQZwrI+e6YajOGD
         lQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=SxRNyyTgaGcOnabRF/Nl097iP0On3pqBUqUfT2/mFd5h/BLl86yXC9JzBECwQbczKd
         ByRCO67szOQhfF35T57O1PGGVB7URb1Fu9i/t/2mGT13ZRnUhcYM+tkoamGaysVEHdPl
         jCpEmG4S9mmHv35fEPNglagGG3HBCIuG+f8bQXlZB+lecwbxte+jW39n/xYwmWLCRTCF
         tLTmGkDSTZJFomEyz9lpAHUjo30g94G7si71Xag3Nx+seDYcDLks6stqeKH9Vu8iXliT
         Swy2xx8n4+l78w9cySsQE+PUU1UX48USkCGgPx+5nJuory/SUypZtsUu0yDgCEpRt4vS
         NuuA==
X-Forwarded-Encrypted: i=1; AL+hErF50oX5lgpy8CE5qWu+OYuon/Oddnd9jzUD0AAmo/3m8HARdX0qUBJ+02EWt3+2ZsKlB+Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uGWM5Q6Bga0WqYkD3pVJ+Z+hPnORcD/qr1IJszgjh/H23p5feVJ
	R307R5eQw/vogpOI6E5Yaf5cHgcS6CBopx9KfYxWi3LFyCCPYoZ5FbuF
X-Gm-Gg: AZFdTZfHmuTMOKGT72dCGRTWcxCkTrCpJgLjmAPjZQldXgYQoeolfFS2sIhRHsCC4Jf
	baZ4GQ3iSvIrSoeBpdA/Czr1cc562DD5L6N+16UzIYKZvRHrz9cB0Phlytwvw1hD3C25D8FB74k
	NDycKLbVEo2coe0fras/Y6rvjQ6GEIVcoexwWUNMUo2dujCZTJLgITWCu7agrx6IcVUUfKHUN9n
	0k4aX3XC94whA60ISKVfvjA+UC5psaXc5YlWJrRhljiK7ROyymoP86RGAvS+VAue6vEl98ZK4C9
	r25Yzm4EIF9PcJIgankGTjsxB64R8wLapqKM3WPfXJDRcXgwWupMyv8gGk5tsC3A8BVKh1AWypz
	yEPsVtfY9Iwrm0tMeoUn55akZ6lYBgxgHwPaEjCZPFNACk3lJp8uZfVvyXbfsSXy7N56aOHvDZD
	fkVnsLtTq3oV4CWOzwvhImjVo6LfzcN1tumvqVALHsN3DaTj2jgzAuc1/WPKfeqCipsxTXn7VNS
	yK1rNkYHnvw7h1Qr/KQZCrGkGGnmAqLfazZ/sArPqd4/bDyYgSXyhC8w1j+mv2FiWeIF3ywoCWp
	xAChgy6BMZzg++HfeKhHY+VhqRN3q2RkjvBbWi/ocoHPgCY53YqZ/UobL9XnKojpJQQoxe8Tl2O
	xjrlY8Ni8M4gZtDqo/QAQs2x3IWX/SRDjrcO2nIQRQBDJIhZvwfumQIejR2HS4X1qwFb0I/tug8
	ThWOX8GAtEyfNmSQ==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


