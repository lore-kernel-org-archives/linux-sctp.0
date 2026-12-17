Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477129;
	b=W/kaWs8/F7WiLiagDMaloBppDjT7U+mzl/X+HF0phDn2SHFeOrWQXjrPecoYshYOyyEp
	 pi4hJihPGXQGAXucnZUbPqnx7mTnBaYsbTZTw+KS6pPOW6n2gLZySnjfVBHy6lB0dfcuM
	 KptRjkQP+kMAPAvopsHVNDzhbiSEsvHC76UO3fyLNJqpwSILmWnM0XziJnvd37QtijdL7
	 U+YJmMurS3lgmKnyQEi9Zjt0tUVS/ywC05oYz4ef8q4PfIqhdAcUcIFz7vG4mS5d7VrBq
	 8tD4DHfvIQjnSZtbg1n4s/sxgq48/PzftsE/vL0A4mWOPQeYxaohr14mxwlPgRGE9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477129;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zeXOy5G07HGLKqGg2QMkXuM19pXloK2zfItl89RPBZQ=;
	b=IPa1EyRPwaLrGaFWfJmL90evfFGCCrtjLUGkE/URQXKD9XDzHEgPNMzG8STij/m9IX3C
	 2+Wi4iLr3uZmmeTd7TbOoHnwadUwCjz3AzkRv1mwlZRWjhe3sfbNYZOdSfvXliDujj3uB
	 1Cg6tuk1ndQali3M39hcHQf1guaENk1O27GR3l0Lj7pKgHUbopfbZYg1S0E88Nn3qGpnx
	 fddFlX9TX+6rhfRLmFF+SO2JV4miDzUUeKddvxjGb9iJKwVrLPFRlagNWZAKZZoCd7RHp
	 h2rm1CPuJ8Pum7JKK8EqX98zeCDUFzXUN4I1MDmGeFsWT1ljaYLznpBcRxDo9vkj9HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSl6WP0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1F1606A6B1;
	Thu, 17 Dec 2026 03:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSl6WP0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239E11F0156E;
	Thu, 17 Dec 2026 03:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477128;
	bh=zeXOy5G07HGLKqGg2QMkXuM19pXloK2zfItl89RPBZQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cSl6WP0EVjimfiFVlsyr92HwnFv1bqEz2j+YJ3q/z0IxJhmPESlE0kvbOdCS0/vFv
	 pRsIJVPSAcmyw3e5VlHkKzPY1Y6xH9yr8XB+SBMmp/h1Icj2vpPYivwf2wOX3kyLvE
	 Z+8Nz/cig4m/zzR1+NXH6BbmaIxXyx8kmNBb3wZPOPsHWQFdIu6TBO9QsR11aT+o9N
	 o0Fqm7bLUweDp1Rd+dqjYGTui2mABgXLX5QqD870kx6wMDYwDqASpAgOyfhCJbRXs/
	 rbDjKzFbrJfKV+bM4LIjGyuEJ6dFl4eVVJnKDUyeWorMkkHVICOzdEJFnPd83ftzcB
	 XUbdRT4nEBf7Q==
Subject: Re: [PATCH net 8/9] selftests: net: sctp: test RTT measurement after
 the timed chunk is abandoned
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 03:12:07 +0000
Message-ID: <179747712768.3147.15830437942651358501@kernel.org>
In-Reply-To: <20261213211121.1036527-9-austin.linux@gmail.com>
References: <20261213211121.1036527-9-austin.linux@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In test_rtt_abandon()
  (tools/testing/selftests/net/sctp_ifwdtsn.c), the comment above the…

--

selftests: net: sctp: test RTT measurement after the timed chunk is abandoned

This commit adds four sctp_ifwdtsn cases in which PR-SCTP abandons the
chunk the client is timing for RTT. The cases cover I-DATA, DATA, T3-rtx
expiry and priority pruning. Each case then raises the netem delay from
50 ms to 150 ms each way and checks that the client's SRTT rises to at
least 1.5 times its old value after eight pings.

> diff --git a/tools/testing/selftests/net/sctp_ifwdtsn.c b/tools/testing/selftests/net/sctp_ifwdtsn.c
> index dea6eaa2a4496..f07421f9b60c1 100644
> --- a/tools/testing/selftests/net/sctp_ifwdtsn.c
> +++ b/tools/testing/selftests/net/sctp_ifwdtsn.c

[ ... ]

> @@ -598,6 +623,94 @@ static bool release_hold(void)

[ ... ]

> +	srtt = client_srtt(cfd);
> +	if (!set_delay(netns, RTT_DELAY))
> +		return KSFT_FAIL;
> +	for (i = 0; i < RTT_PINGS; i++) {
> +		send_msg(cfd, 0, false, MARKER, sizeof(MARKER), 0);
> +		if (!wait_acked(cfd)) {
> +			printf("client: data not acked\n");
> +			return KSFT_FAIL;
> +		}
> +	}
> +	/* spinfo_srtt is in jiffies, so compare it with itself: the new
> +	 * round trip is three times the old, and the pings take the SRTT
> +	 * to over twice its old value.
> +	 */
> +	new_srtt = client_srtt(cfd);
> +	printf("srtt %d before the delay change, %d after\n", srtt, new_srtt);
> +	if (new_srtt <= srtt || 2 * new_srtt < 3 * srtt) {

[Severity: Low]
This isn't a bug, but does the comment in test_rtt_abandon() match the
check below it? The comment says the pings take the SRTT to over twice
its old value. The condition only requires new_srtt to be at least 1.5
times srtt.

The integer update in sctp_transport_update_rto() also doesn't seem to
guarantee more than a doubling on low HZ kernels:

net/sctp/transport.c:sctp_transport_update_rto() {
    ...
			tp->srtt = tp->srtt - (tp->srtt >> rto_alpha)
				+ (rtt >> rto_alpha);
    ...
}

sctp_getsockopt_peer_addr_info() returns that value as-is, in jiffies:

	pinfo.spinfo_srtt = transport->srtt;

At HZ=100 the old SRTT is about 10-11 jiffies and the new RTT is about
31 jiffies, so rtt >> 3 is 3. The eight samples then give either:

    10 -> 12 -> 14 -> 16 -> 17 -> 18 -> 19 -> 20 -> 21

or:

    11 -> 13 -> 15 -> 17 -> 18 -> 19 -> 20 -> 21 -> 22

That is about 2.1x in the first case and exactly 2.0x in the second.

Could the comment say that the 1.5x check leaves margin for this,
rather than saying the SRTT more than doubles?

> +		printf("client did not measure the new RTT\n");
> +		return KSFT_FAIL;
> +	}
> +	return KSFT_PASS;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213211121.1036527-1-austin.linux%40gmail.com
