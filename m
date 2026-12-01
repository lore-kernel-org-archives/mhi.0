Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162793;
	b=dD6+O+3Y07dPegMrSSol6QddLWxF7e4jCSUcKWSLqwabaPmdF9AOTlBEIEjUU3Yzl15v
	 nzQaLgeWu9R22y1WGalJE/l/EE8L9XPTa9Kn2TS18jmOmo7wsTjOEOOMy1krtgsgM+OlD
	 Y/74bGpDRL2S72/qz6r6c3lLgG5q1jinRsZQVSJpYnxjtETHZadpp+YKraUDY9yLTie1r
	 HAF7Lqn1AzRYvgYXEGwJpxiEqQMtTClKsOmMayLpHl1G7JP5shKZiAp6bAPFRFy3mP3UT
	 PoDDlh1MEoFrXJ98kVRkfyaA8mi89xXjU3wJvejdxxbKOAWH4HR0H6gF5NOt2MvQCiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mylITlndYzn2XfuC+4CG/1TA5KHJnol82mzYHpmFcj4=;
	b=bLlbeLi361ZuXKdbbv4GxlWDkZTKE3EM1ptbxFs6tWP2S3sE2WM+7CjMDXKYq74xCAFs
	 izfCm5S5dBefItFeeuynBtYZjK4chM3DfIfDIT7k5CEQq5PSFvAYuxlFL2YjYSPRoz02b
	 f3unoaA2qX6bl6HOwqIsZaZlMlFj0KM2R4Kexv5MDsJNCDEg9Kew4N7MjAQc/zdWfdWNh
	 KzgEqWvQjfUISGp7qKmbDrlQTxVpFtYFdKr/FoU7l28VQyMxugaWRzlPkdnst1eAkAPaP
	 COg4sKMMA6Gjp+rgayf1mzV7+ev9sidjXXqXlIGMHF4Vt1qvD1ZCBYV4gOSxsBspI4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8DvGSdQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXk8GCqv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3836E606A320
	for <mhi@lists.linux.dev>; Tue,  1 Dec 2026 22:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3836E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8DvGSdQ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXk8GCqv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Ks4491066482
	for <mhi@lists.linux.dev>; Tue, 1 Dec 2026 22:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mylITlndYzn2XfuC+4CG/1TA5KHJnol82mzYHpmFcj4=; b=p8DvGSdQ+Ur4WoSu
	YBqU1y70M0gMybpcrmeG9xujlHFqI5GEcEK8Np5w53NA/5DU9MFIBSR2BorW6GMG
	2dAmwjdNySRaTPg0Nrdj8e3cM+3SJtx07rIHEGD3ZPSFjJNkMEH4KXxh9ggQih2V
	8DGgVCeCl8cAMc8vxVggO0HcpXJbQxxYfDr8OegtggHa3vU9pemBGfDblnhUSRns
	gRbD6hHfz6BfqKFzd6/hT+ROhvR3rDvOzFVvc5GfvgcceLPOixKdhHU8//X908Ym
	+Ijz+wlomA9n3ywd1Ntjdl5IhETSXH7ndkBzcV8VN/N7M+nVv1VUtMmoNmckLAWX
	TlJEpA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9g7cr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 22:06:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so4795721eec.0
        for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 14:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796162786; x=1796767586; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mylITlndYzn2XfuC+4CG/1TA5KHJnol82mzYHpmFcj4=;
        b=BXk8GCqv49F9sAavBdpDpsX6j5VMMKD5r6oEw4FD/+/UuElY51sjc3CRkEZadi3y3r
         axz2snxF6e/0/Y/raEG+fMtvUtQGpEYhkb8v4Jgx9JMbtGejNL6eK+Pmpqx8d6hYFHta
         mbjWs4jnL0uv+7d1qToeWViDAwCkFx7CuEVn7yYwur3XeY+JMzqeSboNeTFuGz/Eobpz
         5hghVzOjszRiqgg6vuqFbZZ9ETwd4Opb8iOFteFgueu2BdFufq9fogCCj7xPpHHTCsVL
         AMmKReiUt7ZfnY7ZV1HPuZKjysMf2TikLT2USM4BLBBx1AdjOtHvkOCLjJ7r45DJ0eqb
         qasg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162786; x=1796767586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mylITlndYzn2XfuC+4CG/1TA5KHJnol82mzYHpmFcj4=;
        b=HxdQ68LXmPYG2QOkfifR0r6FRfI6gcKouM9EgXvLsMGJueUCYjhZ5v4ivKVSfuu3TK
         tPX7UbwcYTA4VjCii51C7xKy2qWnEQXWBKFrM16SDeJRG9j6A5CKLuL2b2XqBc8Gm0dq
         La5oH0FZBCeTUXEL3ZkBrIBNIBw1v7WDIeRZ5/jwC6BX720Juvxlyi7HEoIlIoHAhNmE
         CdE1Q45XIpUe9YNK8CFpX8GVJa42/UVowtnMCdOlY0TvNzl5GTDUe9ItzXRv7/LiIVh3
         Cv1RCht6roi4x6Jw7JW1spWcn2jrDHDG30IMeEN3gVex9bKz4g5TMw6l27aNqqPQWCsm
         6EUQ==
X-Forwarded-Encrypted: i=1; AL+hErHXj09X3dfuZpQC5PD7OkK15qimEv8adf2Txy7/CFHxLrZADdhFEltT5PgARGIgAQySneo=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Ptmz1Y7KB3Qo8+6p1+cxdpG8/C4diwsxKTAm8cf7Y/ai4KW5m
	Ta6SX0uj2kKhOM8myv3OoqxXcNlq6o/jgAMmKve+goR4m/fHRk3ieAZyk616uUdl/g/YuJ3nKC2
	Hl4ijfXb2stdb7SQXn+61u2H806ouI1mXzuazJAzdDbesYdL3CcPb4n4=
X-Gm-Gg: AZFdTZdx+DMDSQ7HoiKk8uXhojX+E2G2PjA4c5STDBEOcih1mTzf+noZH7G1jIxJUcW
	kX7p/pyn5pH4Q4xDu00yOvSdbf7DIA30S8PdQGT5EMLbtMK1qFxJua7BtqTtKrUQIPi1ThFgUEY
	pZAL+e1m/CowPPj308vPDwuxkVDzLu+k5W+tKVdjW6tacdbjcBtcvJTujRsDK3JrClySlbjtUL8
	M+vMut9P09hr32bQdNHttR+6auhYmm9rIxxhCQONIu6fXtsfRDuuk7D44xNDS+9GQTZq/r+6Pga
	eiCbqxPPUpWyf3zcO/19NKRMs1bn22FFtZkLfVulKq24phQZ7g6G6fVID65jyYdkSHLwk+4U1ae
	SQAKqy2gY99qDVPy8jw21FwUMUdfsViixyQjkLNDzmbtwv3AwBzDqy75BBHbpA+jVXjJ4StGP5y
	HBzLFxWR3QJtmMpagqIZDzHw==
X-Received: by 2002:a05:7300:26a2:b0:386:b0ea:3263 with SMTP id 5a478bee46e88-386b0ea340cmr28393810eec.40.1796162786229;
        Tue, 01 Dec 2026 14:06:26 -0800 (PST)
X-Received: by 2002:a05:7300:26a2:b0:386:b0ea:3263 with SMTP id 5a478bee46e88-386b0ea340cmr28393782eec.40.1796162785556;
        Tue, 01 Dec 2026 14:06:25 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm106573078eec.13.2026.12.01.14.06.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:06:25 -0800 (PST)
Message-ID: <2cc01439-5efd-4c25-bdb9-1accb7f3bb79@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:06:24 -0700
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
Subject: Re: [PATCH 1/2] bus: mhi: host: Add debug port personality switching
To: Hongxing Xu <xing1989093@163.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <6b3fbc60-34ec-4b7e-bbc7-84a0ec5d496e@oss.qualcomm.com>
 <20261124124319.2316-1-xing1989093@163.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261124124319.2316-1-xing1989093@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0f44e3 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=vc3bFuIfw7S4DPCbS6oA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX3VtNI3ioMcYz
 6D7fxM0Jarm3HL7Z3JuvCzhMSrqABGGMvv87UT5YXAYWPBs8hP7WOb+5f20di6NC2Mtu4e4IgFG
 MZlIxldG7JmAjoBDkNUQ2xL1BmxUmH4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfXydTlFJM74dA2
 jzJCinyqHGhEVE7H32Iy/Xhj9EobtQf3RJT8ikYD7w0xSSS4wWmnreB++7K5limztjG7Cm7RTfz
 PTc9+2/Srv0VikTB6MqZNCkeqCzsfxKp4s5IKe2n6QJ7YZDNzCOdiR7pHKXC6YLBi+ZiTMeHFEO
 JjSlEOAtH6lOVRWXsumf+6uA8xPrGt/1BDf27UCKduBNyJI2MK9Go+7WNnUyGls2Oq6j3t8Dj5C
 sHhzAMZsVMQm7EER5cQsczp1j+7f/jyO0kuuhNU+tv8z1xBWrGNRECznay7/kd+zpHDGKxn+yPs
 2DG6xvGeb/erktqgq+mYYPtJTBeKkWwlb7XB0hknrmmj2IPWe/OUK1/6COVWjg3PiAIuM8Rsnla
 Uk0/bTGxY88bF0nq5Ap2K8fQkAkZzUN6G4JwIjWlZE4tJc7WORMgnF9KtAY0VY3p5pZeuyjqqIF
 5bMD7DlOZNeOXvmDPFg==
X-Proofpoint-ORIG-GUID: 9Rc4BbK_gCEsOHXpUun0K8_wocoZYhOZ
X-Proofpoint-GUID: 9Rc4BbK_gCEsOHXpUun0K8_wocoZYhOZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010088

On 11/24/2026 5:43 AM, Hongxing Xu wrote:
> Two questions, both pointing into this patch, so answering them together.
> 
>>> +What:           /sys/bus/mhi/devices/.../debug_ports
>>
>> Why sysfs and not debugfs?
> 
> Because this is not a debugging aid. It is a documented ABI that end
> users and provisioning tools drive on a shipped system, and it has to
> remain available there.

How is this not a debugging aid? Your patch subject says "Add debug 
port".  Your commit text mentions a "debug personality" and "debug 
ports" among other uses of "debug".

I'm confused, debug != debugging?

I didn't ask this before, but since you are claiming this is not a 
debugging aid, how does one put the device into this alternate mode? 
Load a signed APDP (Apps Processor Debug Policy) file?  That is a 
debugging flow, and not something that is easily done in an arbitrary 
situation.

> What userspace gains is the ability to bring up, on demand, a group of
> ports that a given firmware product configuration does not enable by
> default: the diagnostic interface, and the same applies to the ADB and
> AT ports. A single switch that creates or destroys that whole group is
> what is needed; poking channels one at a time is not. That is why it is
> described alongside the other controller attributes in
> Documentation/ABI/stable/sysfs-bus-mhi.
> 
> debugfs cannot serve this, for two concrete reasons.
> 
> The first is availability. CONFIG_MHI_BUS_DEBUG is a bool with no
> default, so it is off in the configurations product kernels ship, and
> it is a compile-time switch: with it disabled, debugfs.c is not built
> and the calls in mhi_register_controller() resolve to empty stubs. A
> user who needs these ports would have to rebuild the kernel to get at
> the control, which is not a usable interface.

What product kernels are you referring to?  I use CONFIG_MHI_BUS_DEBUG 
regularly on RHEL and Ubuntu for a variety of device types.

This is starting to look like a niche problem.

> The second is capability. MHI's debugfs already exposes states, events,
> channels and devices, and all of them are read-only listings. There is
> no debugfs entry in MHI that can create or destroy an MHI device, so
> this is not a choice between two equivalent interfaces.

I don't know how this is an argument.  What you are arguing for does not 
exist in sysfs either.  You are creating it.

> There is also a security reason to keep these ports off unless they are
> wanted. The diagnostic and ADB ports on a WWAN module are a meaningful
> attack surface, and a module that does not need them should not be
> exposing them. Hiding that decision behind an interface that is absent
> on production kernels would defeat the point.

I thought your argument was that these interfaces are inactive in normal 
mode.  How can they be a security issue?

> 
>>> + * @debug_ports: Whether the debug port personality is active, ...
>>> + * @debug_ports_pending: Latest personality requested from userspace,
>>> + *		 applied by debug_ports_work
>>> + * @debug_ports_work: Applies @debug_ports_pending from the ordered
>>> + *		      high priority workqueue, ...
>>
>> Are these optional?
> 
> None of the three can be dropped for this feature to work, though none
> of them is populated by a driver either.

So every controller must support these?  That's not acceptable to me.

> debug_ports records the personality that is currently applied. It is
> read by mhi_chan_is_available() on every enumeration, which is what
> keeps a debug-only channel hidden while the commercial personality is
> active, and it backs the sysfs attribute so userspace can read back
> what is in effect. It belongs to the controller because the setting
> covers the controller as a whole.
> 
> debug_ports_pending carries the value userspace has just written. The
> create and destroy work cannot run in the store function itself:
> channel devices are created and destroyed by the state transitions on
> the ordered hiprio_wq, and pm_mutex does not exclude those transitions,
> because a transition releases it before calling
> device_for_each_child(). So the work has to be queued on that same
> ordered workqueue, and by the time it runs it needs somewhere to read
> the request from. Keeping it separate from debug_ports also keeps
> "requested" and "applied" distinct while a switch is in flight.
> 
> debug_ports_work is that work item. It is initialised in
> mhi_register_controller() next to the other work items, queued on the
> ordered workqueue, and flushed by the store so the write returns only
> once the ports exist.
> 
> All three are zero-initialised, so a controller that declares no
> debug-only channel starts in the commercial personality and behaves
> exactly as before. I am happy to say so explicitly in the kernel-doc.
> 
> Could I ask what you have in mind here? If the concern is that the docs
> should mark driver-populated fields as optional, these are not
> driver-populated and I can word it that way. If you would rather this
> state lived somewhere other than struct mhi_controller, I would like to
> know your preference before reworking it.

You made a mistake, and I initially missed it.

You document these in the controller config struct, but add them to the 
controller struct.  That is not valid.  One of those structures is 
populated by the controller driver, and the other is not.

This will need to be fixed, but I think there are fundamental problems 
with what you are attempting to accomplish here which should be 
addressed before this implementation detail becomes relevant.

-Jeff

