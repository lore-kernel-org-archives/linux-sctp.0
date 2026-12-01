Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146690;
	b=4HZpEaYghXW6vl7rgikas5/n3vP+Q2sfJWvbFOu9rGcScnaCvLIotnYsq8xxz5ZCZqCR
	 KOs13Di0Mv0dvMIQ20evXDodcHGSA7IArnqh+vb+5UK/PfRDLmsI8USSlBkIyqpAy8Y07
	 PabgvQfnAuaIfcBBj4vIjqZgyTFylDQNez3B8hkW6ZEeRCn1lPALMoBnUkE6kKcsy3nWw
	 Kwcb2VlKy7/kz6B2eoX+b3V/UH7++oHo1dWZ445MgTI6lWBA97C30I2umINdBzfuIf5k4
	 0SwDzNd523eIT7bgbvn/37AN6f/IKvpxhwcpoW8vnPuZHoH0s5GKLVt+9tJiHdHP3hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
	b=qHLBdwLZt7VqOMG9N/CsS6IVtSNUQT8CzqR+Rc2cqLLvuA/KDahJjWYyK+uaF0pk0g4L
	 5a8I70PWuXNs0ZQq4tGYLQNHdnOOvRvoKv8iguCc/C9VMbNS2q7HTmRWc+ilgQ8K3S2bV
	 RxdRfbG0zxz8m5dBLomNDPZo1HxElWTKR96p0+95t0JKus/8U8LIZQApe8vWvkVa3OZOL
	 iheCXCAdgDYZbkuFqW8SuhLbEWWH1Gu0LNQr286+gI7voVe6CqPJC+FPI44WGhlqFHcU6
	 z+JHj5CKF1Qo3aUzATh43cpeuXdEEzBH8BaMWqJC1L1dPiJCPSqBH8xwTSn9XZK9qHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oKRV/YhK";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FBE606A31A
	for <linux-sctp@vger.kernel.org>; Tue,  1 Dec 2026 17:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oKRV/YhK
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso14729614eec.0
        for <linux-sctp@vger.kernel.org>; Tue, 01 Dec 2026 09:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146690; x=1796751490; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
        b=oKRV/YhKQuWlf5eTa9MK40ysosqnwvKOWEPcjMUGKqgEgROctoBigmeUUPDtRsJPWl
         COwSlZAzea6kmMPWlTTa3CQ8fX76KQA5DeQkKfwz95SNsD4Wghl0e+kB+Pz5TPj2cOFx
         oaWPtqHEz5KUKkVHSyh+al5QoJvgJiLKY9PkRmNA+qdPSBNZrQ8ZqvjNb2CUU7W8n0ZU
         iNy1AOmz+QNgBbsBwrPRYZbp5+ZUz+M/GOgrP8DyTU0XoP7TVLtCqcYtz89+w3c4/RzU
         b40W/vN8TuAwycnwaIySc8XsESl89Q2DOly4q9ANngbJh1EZeA8PBmWn2qrd7gKheDo9
         uXVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146690; x=1796751490;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
        b=iYxWIEKEIMQE56juJ2Vz3GmGl9pCXEVMEiTTKBeFiMJhCGHkmiGopsgmn98QzK5b0r
         i7+fVl0+akCdzj+cYWrcLsYBk5gJiKDolIWYZnFaadayrmSgDbr3ZdYU0j1Z3sIKze35
         kbl5eSZlGQJanzzXym5rsGgZyZvxVFe21gcPocrILDr1FgRJiF9ug+W39K0MOsUNIqby
         A8vFIolwmU0Ga2HlROuFlja4ZWbnyn+ft1Ka5+2UknwGhQIbJAgx4AuwoZHKo94X+IJI
         i/Eoso+XQ2wN+jWkrkHKeeXxjyV3B7tmIAxy/xlr9i5NdXMoJCed5sqMy+2msnvHX1C6
         rq7g==
X-Forwarded-Encrypted: i=1; AL+hErEx3gjfdvnRJrHPhclg3dmSZypXZ3ecDc6Enfw/BCOztLUmWOVjnv1jt19DRU7L+DS1VrKDFPhEDYnT@vger.kernel.org
X-Gm-Message-State: APuU4Z8MdiyuvWGdO11Hrp4TewD1tW3UELsyZ6e/erKBsq8S6JPYp0yV
	xYzLI0rqSPitvrP0v0edJYoeSOjSn9IaxMZLZoUICM8KmnVpN2mDvTPSpo7bSNBjU8OeLBUlEPu
	KNy5LYrxekQ==
X-Received: from dyjk39.prod.google.com ([2002:a05:7300:2727:b0:386:f19c:18bb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69d4:b0:386:5adb:ac25
 with SMTP id 5a478bee46e88-3865adbb1d2mr29745323eec.22.1796146689394; Tue, 01
 Dec 2026 09:38:09 -0800 (PST)
Date: Tue,  1 Dec 2026 09:38:07 -0800
In-Reply-To: <CADvbK_dWxgqXMjEpAO420-E=d=0HH=jGpef0XL3GHSq0By5dmg@mail.gmail.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119170342.1508789-1-irogers@google.com> <CADvbK_fM=xmwthLnz=j7YqRghc6ncDo8ESVYgWYeR0t_Byubhg@mail.gmail.com>
 <willemb.10dbd5ae83053@google.com> <CADvbK_dWxgqXMjEpAO420-E=d=0HH=jGpef0XL3GHSq0By5dmg@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201173807.1423448-1-irogers@google.com>
Subject: Re: [PATCH net] sctp: initialize new_value in custom proc_dointvec
 sysctl handlers
From: Ian Rogers <irogers@google.com>
To: Xin Long <lucien.xin@gmail.com>
Cc: willemb@google.com, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 2:17 PM Xin Long <lucien.xin@gmail.com> wrote:
>
> On Wed, Nov 25, 2026 at 8:43 PM <willemb@google.com> wrote:
> >
> > Returning early on reads (`if (!write) return proc_dointvec(ctl, write,
> > buffer, lenp, ppos);`), initializing `old_value = READ_ONCE(...)` /
> > `new_value = old_value` unconditionally on the write path (keeping Clang's
> > -Wconditional-uninitialized happy), and gating the commit block on
> > `new_value != old_value` with WRITE_ONCE() avoids both the data race and
> > stale writebacks on ignored writes.
> Right.
>
> I think you can replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max()
> with proc_dointvec_minmax().
>
> Then apply Willem's suggestion only to proc_sctp_do_auth() and
> proc_sctp_do_probe_interval().
[...]
> With sctp_sysctl_mutex, we don't need the extra old_value variable, unlike
> in proc_sctp_do_auth() and proc_sctp_do_probe_interval() above.

Thanks both for the thorough review! I've updated the patch to replace
proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
proc_dointvec_minmax(), apply the early !write return + READ_ONCE() /
WRITE_ONCE() + new_value != old_value check to proc_sctp_do_auth() and
proc_sctp_do_probe_interval(), and hold sctp_sysctl_mutex across
new_value initialization and proc_dointvec() in proc_sctp_do_udp_port().

I also reproduced the unpatched stack corruption/-EINVAL in QEMU with
CONFIG_INIT_STACK_NONE=y and verified the fix under
CONFIG_KCSAN_STRICT=y, CONFIG_PROVE_LOCKING=y, and
tools/testing/selftests/net/sctp_vrf.sh. I'll send v2 shortly.

Thanks,
Ian

pw-bot: cr
